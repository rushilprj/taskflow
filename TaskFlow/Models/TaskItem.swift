//
//  TaskItem.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import Foundation

public struct TaskItem: Identifiable, Codable, Equatable {
    public var id: UUID
    public var title: String
    public var notes: String
    public var isCompleted: Bool
    public var priority: Priority
    public var category: TaskCategory
    public var dueDate: Date?
    public var tags: [String]
    public var isPinned: Bool
    public var createdAt: Date
    public var completedAt: Date?
    
    public init(
        id: UUID = UUID(),
        title: String,
        notes: String = "",
        isCompleted: Bool = false,
        priority: Priority = .medium,
        category: TaskCategory = .personal,
        dueDate: Date? = nil,
        tags: [String] = [],
        isPinned: Bool = false,
        createdAt: Date = Date(),
        completedAt: Date? = nil
    ) {
        self.id = id
        self.title = title
        self.notes = notes
        self.isCompleted = isCompleted
        self.priority = priority
        self.category = category
        self.dueDate = dueDate
        self.tags = tags
        self.isPinned = isPinned
        self.createdAt = createdAt
        self.completedAt = completedAt
    }
    
    public var isOverdue: Bool {
        guard let due = dueDate, !isCompleted else { return false }
        return due < Calendar.current.startOfDay(for: Date())
    }
    
    public var isDueToday: Bool {
        guard let due = dueDate else { return false }
        return Calendar.current.isDateInToday(due)
    }
    
    public var isDueTomorrow: Bool {
        guard let due = dueDate else { return false }
        return Calendar.current.isDateInTomorrow(due)
    }
    
    public var formattedDueDate: String? {
        guard let due = dueDate else { return nil }
        let calendar = Calendar.current
        if calendar.isDateInToday(due) {
            let formatter = DateFormatter()
            formatter.dateFormat = "h:mm a"
            return "Today at \(formatter.string(from: due))"
        } else if calendar.isDateInTomorrow(due) {
            return "Tomorrow"
        } else if calendar.isDateInYesterday(due) {
            return "Overdue (Yesterday)"
        } else {
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            return formatter.string(from: due)
        }
    }
}
