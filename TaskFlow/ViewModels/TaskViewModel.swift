//
//  TaskViewModel.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import SwiftUI
import Combine

public enum TaskFilter: String, CaseIterable, Identifiable {
    case all = "All"
    case today = "Today"
    case upcoming = "Upcoming"
    case highPriority = "Priority"
    case completed = "Done"
    
    public var id: String { rawValue }
    
    public var iconName: String {
        switch self {
        case .all: return "tray.fill"
        case .today: return "sun.max.fill"
        case .upcoming: return "calendar.badge.clock"
        case .highPriority: return "exclamationmark.triangle.fill"
        case .completed: return "checkmark.seal.fill"
        }
    }
}

public enum SortOption: String, CaseIterable, Identifiable {
    case dueDate = "Due Date"
    case priority = "Priority"
    case title = "Title"
    case createdDate = "Date Created"
    
    public var id: String { rawValue }
}

public class TaskViewModel: ObservableObject {
    @Published public var tasks: [TaskItem] = [] {
        didSet {
            saveTasks()
        }
    }
    
    @Published public var searchText: String = ""
    @Published public var selectedFilter: TaskFilter = .all
    @Published public var selectedCategory: TaskCategory? = nil
    @Published public var selectedSort: SortOption = .dueDate
    
    private let storageKey = "taskflow_saved_tasks_v1"
    
    public init() {
        loadTasks()
        if tasks.isEmpty {
            loadInitialDemoTasks()
        }
    }
    
    private func saveTasks() {
        if let encoded = try? JSONEncoder().encode(tasks) {
            UserDefaults.standard.set(encoded, forKey: storageKey)
        }
    }
    
    private func loadTasks() {
        if let data = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode([TaskItem].self, from: data) {
            self.tasks = decoded
        }
    }
    
    public func loadInitialDemoTasks() {
        let calendar = Calendar.current
        let now = Date()
        
        let demoTasks: [TaskItem] = [
            TaskItem(
                title: "Launch TaskFlow Pro Architecture",
                notes: "Review SwiftUI lifecycle, state isolation, and UI performance.",
                isCompleted: true,
                priority: .urgent,
                category: .work,
                dueDate: calendar.date(byAdding: .hour, value: -3, to: now),
                tags: ["iOS", "Architecture", "SwiftUI"],
                isPinned: true,
                createdAt: calendar.date(byAdding: .day, value: -1, to: now) ?? now,
                completedAt: now
            ),
            TaskItem(
                title: "Quarterly Financial Review",
                notes: "Analyze subscription ARR and prepare summary slides.",
                isCompleted: false,
                priority: .high,
                category: .finance,
                dueDate: calendar.date(byAdding: .hour, value: 4, to: now),
                tags: ["Finance", "Q3"],
                isPinned: true
            ),
            TaskItem(
                title: "Morning HIIT & Core Workout",
                notes: "45 minutes high intensity interval session + stretching.",
                isCompleted: true,
                priority: .medium,
                category: .health,
                dueDate: calendar.date(byAdding: .hour, value: -2, to: now),
                tags: ["Fitness", "Health"],
                completedAt: now
            ),
            TaskItem(
                title: "Design System Tokens & Paywall",
                notes: "Craft glassmorphic card overlays, gradient borders, and typography scale.",
                isCompleted: false,
                priority: .high,
                category: .work,
                dueDate: calendar.date(byAdding: .day, value: 1, to: now),
                tags: ["Design", "UI/UX"]
            ),
            TaskItem(
                title: "Read Clean Architecture Chapters 4-6",
                notes: "Focus on dependency inversion and repository boundaries.",
                isCompleted: false,
                priority: .low,
                category: .study,
                dueDate: calendar.date(byAdding: .day, value: 2, to: now),
                tags: ["Books", "SelfGrowth"]
            ),
            TaskItem(
                title: "Organic Grocery Restock",
                notes: "Almond milk, avocados, berries, cold brew, and salmon fillets.",
                isCompleted: false,
                priority: .medium,
                category: .shopping,
                dueDate: calendar.date(byAdding: .day, value: 3, to: now),
                tags: ["Home", "Errands"]
            ),
            TaskItem(
                title: "Brainstorm AI Assistant Voice Features",
                notes: "Explore offline transcription and smart task parsing shortcuts.",
                isCompleted: false,
                priority: .urgent,
                category: .ideas,
                dueDate: calendar.date(byAdding: .day, value: 4, to: now),
                tags: ["Innovation", "AI"]
            )
        ]
        
        self.tasks = demoTasks
    }
    
    // MARK: - Filtered & Sorted Tasks
    public var filteredTasks: [TaskItem] {
        var result = tasks
        
        // Search Filter
        if !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            let query = searchText.lowercased()
            result = result.filter { task in
                task.title.lowercased().contains(query) ||
                task.notes.lowercased().contains(query) ||
                task.tags.contains(where: { $0.lowercased().contains(query) })
            }
        }
        
        // Category Filter
        if let category = selectedCategory {
            result = result.filter { $0.category == category }
        }
        
        // Main Tab Filter
        switch selectedFilter {
        case .all:
            break
        case .today:
            result = result.filter { $0.isDueToday }
        case .upcoming:
            result = result.filter { task in
                guard let due = task.dueDate else { return false }
                return due > Date() && !task.isCompleted
            }
        case .highPriority:
            result = result.filter { $0.priority == .urgent || $0.priority == .high }
        case .completed:
            result = result.filter { $0.isCompleted }
        }
        
        // Sort
        result.sort { a, b in
            if a.isPinned != b.isPinned {
                return a.isPinned && !b.isPinned
            }
            switch selectedSort {
            case .dueDate:
                let dateA = a.dueDate ?? Date.distantFuture
                let dateB = b.dueDate ?? Date.distantFuture
                return dateA < dateB
            case .priority:
                return a.priority.order < b.priority.order
            case .title:
                return a.title.localizedCaseInsensitiveCompare(b.title) == .orderedAscending
            case .createdDate:
                return a.createdAt > b.createdAt
            }
        }
        
        return result
    }
    
    // MARK: - CRUD
    public func addTask(
        title: String,
        notes: String = "",
        priority: Priority = .medium,
        category: TaskCategory = .personal,
        dueDate: Date? = nil,
        tags: [String] = [],
        isPinned: Bool = false
    ) {
        let newTask = TaskItem(
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            notes: notes.trimmingCharacters(in: .whitespacesAndNewlines),
            priority: priority,
            category: category,
            dueDate: dueDate,
            tags: tags,
            isPinned: isPinned
        )
        withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
            tasks.insert(newTask, at: 0)
        }
    }
    
    public func updateTask(_ task: TaskItem) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                tasks[index] = task
            }
        }
    }
    
    public func toggleCompletion(for task: TaskItem) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                tasks[index].isCompleted.toggle()
                tasks[index].completedAt = tasks[index].isCompleted ? Date() : nil
            }
        }
    }
    
    public func togglePin(for task: TaskItem) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            withAnimation(.easeInOut) {
                tasks[index].isPinned.toggle()
            }
        }
    }
    
    public func deleteTask(_ task: TaskItem) {
        withAnimation(.easeOut(duration: 0.25)) {
            tasks.removeAll { $0.id == task.id }
        }
    }
    
    public func deleteTasks(at offsets: IndexSet) {
        let toDelete = offsets.map { filteredTasks[$0] }
        withAnimation(.easeOut(duration: 0.25)) {
            for item in toDelete {
                tasks.removeAll { $0.id == item.id }
            }
        }
    }
    
    public func clearCompletedTasks() {
        withAnimation(.easeOut(duration: 0.3)) {
            tasks.removeAll { $0.isCompleted }
        }
    }
    
    public func resetToDemoData() {
        tasks.removeAll()
        loadInitialDemoTasks()
    }
    
    // MARK: - Productivity Metrics
    public var completedCount: Int {
        tasks.filter { $0.isCompleted }.count
    }
    
    public var pendingCount: Int {
        tasks.filter { !$0.isCompleted }.count
    }
    
    public var overdueCount: Int {
        tasks.filter { $0.isOverdue }.count
    }
    
    public var todayCount: Int {
        tasks.filter { $0.isDueToday }.count
    }
    
    public var completionRate: Double {
        guard !tasks.isEmpty else { return 0.0 }
        return Double(completedCount) / Double(tasks.count)
    }
    
    public var currentStreak: Int {
        // Calculated based on completed tasks
        return max(3, completedCount)
    }
    
    public var categoryDistribution: [(TaskCategory, Int, Double)] {
        guard !tasks.isEmpty else { return [] }
        var result: [(TaskCategory, Int, Double)] = []
        for cat in TaskCategory.allCases {
            let count = tasks.filter { $0.category == cat }.count
            if count > 0 {
                let ratio = Double(count) / Double(tasks.count)
                result.append((cat, count, ratio))
            }
        }
        return result.sorted { $0.1 > $1.1 }
    }
}
