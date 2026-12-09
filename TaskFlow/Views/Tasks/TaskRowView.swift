//
//  TaskRowView.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import SwiftUI

public struct TaskRowView: View {
    public let task: TaskItem
    public let onToggleComplete: () -> Void
    public let onTogglePin: () -> Void
    public let onEdit: () -> Void
    public let onDelete: () -> Void
    
    @EnvironmentObject private var themeManager: ThemeManager
    
    public init(
        task: TaskItem,
        onToggleComplete: @escaping () -> Void,
        onTogglePin: @escaping () -> Void,
        onEdit: @escaping () -> Void,
        onDelete: @escaping () -> Void
    ) {
        self.task = task
        self.onToggleComplete = onToggleComplete
        self.onTogglePin = onTogglePin
        self.onEdit = onEdit
        self.onDelete = onDelete
    }
    
    public var body: some View {
        HStack(alignment: .top, spacing: 14) {
            // Checkbox
            Button(action: onToggleComplete) {
                ZStack {
                    Circle()
                        .stroke(task.isCompleted ? themeManager.currentTheme.primaryColor : Color.secondary.opacity(0.4), lineWidth: 2)
                        .frame(width: 24, height: 24)
                    
                    if task.isCompleted {
                        Circle()
                            .fill(themeManager.currentTheme.primaryColor)
                            .frame(width: 24, height: 24)
                        
                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .black))
                            .foregroundColor(.white)
                    }
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(PlainButtonStyle())
            .padding(.top, 2)
            
            // Content
            VStack(alignment: .leading, spacing: 6) {
                // Title and Pin
                HStack(alignment: .center, spacing: 6) {
                    if task.isPinned {
                        Image(systemName: "pin.fill")
                            .font(.system(size: 11))
                            .foregroundColor(.orange)
                    }
                    
                    Text(task.title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(task.isCompleted ? .secondary : .primary)
                        .strikethrough(task.isCompleted, color: .secondary)
                        .lineLimit(2)
                    
                    Spacer()
                    
                    PriorityBadge(priority: task.priority)
                }
                
                // Notes preview
                if !task.notes.isEmpty {
                    Text(task.notes)
                        .font(.system(size: 13))
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }
                
                // Metadata Row: Category, Due Date, Tags
                HStack(spacing: 8) {
                    CategoryBadge(category: task.category)
                    
                    if let dueString = task.formattedDueDate {
                        HStack(spacing: 4) {
                            Image(systemName: task.isOverdue ? "exclamationmark.circle.fill" : "calendar")
                                .font(.system(size: 10))
                            Text(dueString)
                                .font(.system(size: 11, weight: task.isOverdue ? .bold : .regular))
                        }
                        .foregroundColor(task.isOverdue ? .red : .secondary)
                        .padding(.horizontal, 7)
                        .padding(.vertical, 3)
                        .background(task.isOverdue ? Color.red.opacity(0.1) : Color(UIColor.tertiarySystemFill))
                        .clipShape(Capsule())
                    }
                    
                    Spacer()
                }
                .padding(.top, 2)
                
                // Tags
                if !task.tags.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 5) {
                            ForEach(task.tags, id: \.self) { tag in
                                TagChip(text: tag)
                            }
                        }
                    }
                    .padding(.top, 1)
                }
            }
        }
        .padding(.vertical, 14)
        .padding(.horizontal, 16)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(UIColor.secondarySystemGroupedBackground))
                .shadow(color: Color.black.opacity(0.03), radius: 6, x: 0, y: 2)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(task.isPinned ? Color.orange.opacity(0.3) : Color.primary.opacity(0.04), lineWidth: 1)
        )
        .contentShape(Rectangle())
        .onTapGesture {
            onEdit()
        }
        .contextMenu {
            Button(action: onToggleComplete) {
                Label(task.isCompleted ? "Mark Incomplete" : "Mark Complete",
                      systemImage: task.isCompleted ? "circle" : "checkmark.circle")
            }
            Button(action: onTogglePin) {
                Label(task.isPinned ? "Unpin Task" : "Pin to Top",
                      systemImage: task.isPinned ? "pin.slash" : "pin")
            }
            Button(action: onEdit) {
                Label("Edit Task", systemImage: "pencil")
            }
            Divider()
            Button(role: .destructive, action: onDelete) {
                Label("Delete Task", systemImage: "trash")
            }
        }
        .swipeActions(edge: .leading) {
            Button(action: onToggleComplete) {
                Label("Done", systemImage: "checkmark")
            }
            .tint(themeManager.currentTheme.primaryColor)
            
            Button(action: onTogglePin) {
                Label("Pin", systemImage: "pin")
            }
            .tint(.orange)
        }
        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
            Button(role: .destructive, action: onDelete) {
                Label("Delete", systemImage: "trash")
            }
            Button(action: onEdit) {
                Label("Edit", systemImage: "pencil")
            }
            .tint(.blue)
        }
    }
}
