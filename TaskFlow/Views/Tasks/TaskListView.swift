//
//  TaskListView.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import SwiftUI

public struct TaskListView: View {
    @EnvironmentObject private var taskViewModel: TaskViewModel
    @EnvironmentObject private var authViewModel: AuthViewModel
    @EnvironmentObject private var themeManager: ThemeManager
    
    @State private var showingAddTaskSheet: Bool = false
    @State private var taskToEdit: TaskItem? = nil
    
    public init() {}
    
    public var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                Color(UIColor.systemGroupedBackground)
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header Bar
                    headerBar
                        .padding(.horizontal, 20)
                        .padding(.top, 10)
                        .padding(.bottom, 12)
                    
                    // Search Bar
                    searchBar
                        .padding(.horizontal, 20)
                        .padding(.bottom, 12)
                    
                    // Filter Bar (All, Today, Upcoming, Priority, Done)
                    filterPillBar
                        .padding(.bottom, 8)
                    
                    // Category Horizontal Carousel
                    categoryCarousel
                        .padding(.bottom, 12)
                    
                    // Main Tasks List or Empty State
                    if taskViewModel.filteredTasks.isEmpty {
                        emptyStateView
                    } else {
                        taskListContent
                    }
                }
                
                // Floating Action Button (+ Add Task)
                floatingAddButton
                    .padding(.trailing, 22)
                    .padding(.bottom, 22)
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showingAddTaskSheet) {
                TaskEditorSheet { title, notes, priority, category, dueDate, tags, isPinned in
                    taskViewModel.addTask(
                        title: title,
                        notes: notes,
                        priority: priority,
                        category: category,
                        dueDate: dueDate,
                        tags: tags,
                        isPinned: isPinned
                    )
                }
                .environmentObject(themeManager)
            }
            .sheet(item: $taskToEdit) { task in
                TaskEditorSheet(taskToEdit: task) { title, notes, priority, category, dueDate, tags, isPinned in
                    var updated = task
                    updated.title = title
                    updated.notes = notes
                    updated.priority = priority
                    updated.category = category
                    updated.dueDate = dueDate
                    updated.tags = tags
                    updated.isPinned = isPinned
                    taskViewModel.updateTask(updated)
                }
                .environmentObject(themeManager)
            }
        }
    }
    
    // MARK: - Header Bar
    private var headerBar: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(Date().formatted(.dateTime.weekday(.wide).month().day()))
                    .font(.caption.bold())
                    .foregroundColor(.secondary)
                    .textCase(.uppercase)
                
                let firstName = authViewModel.currentUser?.name.components(separatedBy: " ").first ?? "Alex"
                Text("Hello, \(firstName) 👋")
                    .font(.system(size: 26, weight: .heavy, design: .rounded))
                    .foregroundColor(.primary)
            }
            
            Spacer()
            
            // Sort Menu
            Menu {
                ForEach(SortOption.allCases) { opt in
                    Button(action: {
                        taskViewModel.selectedSort = opt
                    }) {
                        HStack {
                            Text("Sort by \(opt.rawValue)")
                            if taskViewModel.selectedSort == opt {
                                Image(systemName: "checkmark")
                            }
                        }
                    }
                }
            } label: {
                Image(systemName: "arrow.up.arrow.down.circle.fill")
                    .font(.system(size: 24))
                    .foregroundColor(themeManager.currentTheme.primaryColor)
            }
        }
    }
    
    // MARK: - Search Bar
    private var searchBar: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.secondary)
            
            TextField("Search tasks, notes, or tags...", text: $taskViewModel.searchText)
                .textInputAutocapitalization(.never)
            
            if !taskViewModel.searchText.isEmpty {
                Button(action: { taskViewModel.searchText = "" }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color(UIColor.secondarySystemGroupedBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(Color.primary.opacity(0.05), lineWidth: 1)
        )
    }
    
    // MARK: - Filter Bar
    private var filterPillBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(TaskFilter.allCases) { filter in
                    let isSelected = taskViewModel.selectedFilter == filter
                    Button(action: {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                            taskViewModel.selectedFilter = filter
                        }
                    }) {
                        HStack(spacing: 6) {
                            Image(systemName: filter.iconName)
                                .font(.system(size: 12, weight: .semibold))
                            Text(filter.rawValue)
                                .font(.system(size: 13, weight: isSelected ? .bold : .medium))
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .foregroundColor(isSelected ? .white : .primary)
                        .background(
                            Capsule()
                                .fill(isSelected ? themeManager.currentTheme.primaryColor : Color(UIColor.secondarySystemGroupedBackground))
                                .shadow(color: isSelected ? themeManager.currentTheme.primaryColor.opacity(0.3) : Color.clear, radius: 4, x: 0, y: 2)
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.horizontal, 20)
        }
    }
    
    // MARK: - Category Carousel
    private var categoryCarousel: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                // "All Categories" chip
                Button(action: {
                    withAnimation { taskViewModel.selectedCategory = nil }
                }) {
                    Text("All Categories")
                        .font(.system(size: 12, weight: taskViewModel.selectedCategory == nil ? .bold : .regular))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(taskViewModel.selectedCategory == nil ? Color.primary.opacity(0.12) : Color.clear)
                        .foregroundColor(.primary)
                        .clipShape(Capsule())
                }
                .buttonStyle(PlainButtonStyle())
                
                ForEach(TaskCategory.allCases) { cat in
                    let isSelected = taskViewModel.selectedCategory == cat
                    Button(action: {
                        withAnimation {
                            if taskViewModel.selectedCategory == cat {
                                taskViewModel.selectedCategory = nil
                            } else {
                                taskViewModel.selectedCategory = cat
                            }
                        }
                    }) {
                        HStack(spacing: 4) {
                            Image(systemName: cat.iconName)
                                .font(.system(size: 10))
                            Text(cat.rawValue)
                                .font(.system(size: 12, weight: isSelected ? .bold : .medium))
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .foregroundColor(isSelected ? .white : cat.themeColor)
                        .background(
                            Capsule()
                                .fill(isSelected ? cat.themeColor : cat.themeColor.opacity(0.12))
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.horizontal, 20)
        }
    }
    
    // MARK: - Task List Content
    private var taskListContent: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(taskViewModel.filteredTasks) { task in
                    TaskRowView(
                        task: task,
                        onToggleComplete: {
                            taskViewModel.toggleCompletion(for: task)
                        },
                        onTogglePin: {
                            taskViewModel.togglePin(for: task)
                        },
                        onEdit: {
                            taskToEdit = task
                        },
                        onDelete: {
                            taskViewModel.deleteTask(task)
                        }
                    )
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 90)
        }
    }
    
    // MARK: - Empty State
    private var emptyStateView: some View {
        VStack(spacing: 16) {
            Spacer()
            
            ZStack {
                Circle()
                    .fill(themeManager.currentTheme.primaryColor.opacity(0.1))
                    .frame(width: 90, height: 90)
                
                Image(systemName: "checkmark.circle.badge.questionmark")
                    .font(.system(size: 42))
                    .foregroundColor(themeManager.currentTheme.primaryColor)
            }
            
            Text("No Tasks Found")
                .font(.headline.bold())
                .foregroundColor(.primary)
            
            Text("You're all caught up, or your filters didn't match any tasks.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Button(action: {
                showingAddTaskSheet = true
            }) {
                HStack(spacing: 6) {
                    Image(systemName: "plus")
                    Text("Create New Task")
                }
                .font(.subheadline.bold())
                .foregroundColor(.white)
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .background(themeManager.currentTheme.gradient)
                .clipShape(Capsule())
                .shadow(color: themeManager.currentTheme.primaryColor.opacity(0.3), radius: 6, y: 3)
            }
            .padding(.top, 8)
            
            Spacer()
        }
    }
    
    // MARK: - Floating Add Button
    private var floatingAddButton: some View {
        Button(action: {
            showingAddTaskSheet = true
        }) {
            HStack(spacing: 8) {
                Image(systemName: "plus")
                    .font(.system(size: 20, weight: .bold))
                Text("New Task")
                    .font(.system(size: 16, weight: .bold))
            }
            .foregroundColor(.white)
            .padding(.horizontal, 22)
            .padding(.vertical, 15)
            .background(themeManager.currentTheme.gradient)
            .clipShape(Capsule())
            .shadow(color: themeManager.currentTheme.primaryColor.opacity(0.4), radius: 12, x: 0, y: 6)
        }
        .buttonStyle(ScaleButtonStyle())
    }
}
