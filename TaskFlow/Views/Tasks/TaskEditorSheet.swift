//
//  TaskEditorSheet.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import SwiftUI

public struct TaskEditorSheet: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var themeManager: ThemeManager
    
    public var taskToEdit: TaskItem?
    public var onSave: (String, String, Priority, TaskCategory, Date?, [String], Bool) -> Void
    
    @State private var title: String = ""
    @State private var notes: String = ""
    @State private var priority: Priority = .medium
    @State private var category: TaskCategory = .personal
    @State private var hasDueDate: Bool = false
    @State private var dueDate: Date = Date()
    @State private var tags: [String] = []
    @State private var newTagText: String = ""
    @State private var isPinned: Bool = false
    
    public init(
        taskToEdit: TaskItem? = nil,
        onSave: @escaping (String, String, Priority, TaskCategory, Date?, [String], Bool) -> Void
    ) {
        self.taskToEdit = taskToEdit
        self.onSave = onSave
    }
    
    public var body: some View {
        NavigationStack {
            Form {
                // Section 1: Title & Notes
                Section {
                    TextField("What needs to be done?", text: $title)
                        .font(.system(size: 17, weight: .semibold))
                    
                    ZStack(alignment: .topLeading) {
                        if notes.isEmpty {
                            Text("Add notes, subtasks, or links...")
                                .foregroundColor(.secondary.opacity(0.6))
                                .padding(.top, 8)
                        }
                        TextEditor(text: $notes)
                            .frame(minHeight: 80)
                    }
                } header: {
                    Text("Task Details")
                }
                
                // Section 2: Priority
                Section {
                    HStack(spacing: 8) {
                        ForEach(Priority.allCases) { p in
                            priorityOptionButton(p)
                        }
                    }
                    .padding(.vertical, 4)
                } header: {
                    Text("Priority")
                }
                
                // Section 3: Category
                Section {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(TaskCategory.allCases) { cat in
                                categoryOptionButton(cat)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                } header: {
                    Text("Category")
                }
                
                // Section 4: Schedule / Due Date
                Section {
                    Toggle("Set Due Date", isOn: $hasDueDate.animation())
                    
                    if hasDueDate {
                        // Quick Presets
                        HStack(spacing: 8) {
                            quickDateButton("Today") {
                                dueDate = Date()
                            }
                            quickDateButton("Tomorrow") {
                                dueDate = Calendar.current.date(byAdding: .day, value: 1, to: Date()) ?? Date()
                            }
                            quickDateButton("Next Week") {
                                dueDate = Calendar.current.date(byAdding: .day, value: 7, to: Date()) ?? Date()
                            }
                        }
                        .padding(.vertical, 2)
                        
                        DatePicker(
                            "Due Date & Time",
                            selection: $dueDate,
                            displayedComponents: [.date, .hourAndMinute]
                        )
                        .datePickerStyle(.compact)
                    }
                } header: {
                    Text("Schedule")
                }
                
                // Section 5: Tags
                Section {
                    if !tags.isEmpty {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 6) {
                                ForEach(tags, id: \.self) { tag in
                                    HStack(spacing: 4) {
                                        Text("#\(tag)")
                                            .font(.caption.bold())
                                        Button(action: {
                                            tags.removeAll { $0 == tag }
                                        }) {
                                            Image(systemName: "xmark.circle.fill")
                                                .font(.system(size: 12))
                                        }
                                    }
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(themeManager.currentTheme.primaryColor.opacity(0.12))
                                    .foregroundColor(themeManager.currentTheme.primaryColor)
                                    .clipShape(Capsule())
                                }
                            }
                        }
                        .padding(.vertical, 2)
                    }
                    
                    HStack {
                        TextField("New tag (e.g. Work, Urgent)", text: $newTagText)
                            .textInputAutocapitalization(.never)
                        
                        Button("Add") {
                            addTag()
                        }
                        .disabled(newTagText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        .font(.footnote.bold())
                    }
                } header: {
                    Text("Tags")
                }
                
                // Section 6: Options
                Section {
                    Toggle("Pin to Top of List", isOn: $isPinned)
                } header: {
                    Text("Options")
                }
            }
            .navigationTitle(taskToEdit == nil ? "New Task" : "Edit Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(taskToEdit == nil ? "Create" : "Save") {
                        onSave(
                            title,
                            notes,
                            priority,
                            category,
                            hasDueDate ? dueDate : nil,
                            tags,
                            isPinned
                        )
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .font(.body.bold())
                    .foregroundColor(themeManager.currentTheme.primaryColor)
                }
            }
            .onAppear {
                if let task = taskToEdit {
                    self.title = task.title
                    self.notes = task.notes
                    self.priority = task.priority
                    self.category = task.category
                    self.hasDueDate = task.dueDate != nil
                    self.dueDate = task.dueDate ?? Date()
                    self.tags = task.tags
                    self.isPinned = task.isPinned
                }
            }
        }
    }
    
    private func addTag() {
        let trimmed = newTagText.trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "#", with: "")
        guard !trimmed.isEmpty, !tags.contains(trimmed) else { return }
        tags.append(trimmed)
        newTagText = ""
    }
    
    @ViewBuilder
    private func priorityOptionButton(_ p: Priority) -> some View {
        let isSelected = priority == p
        Button(action: { priority = p }) {
            VStack(spacing: 4) {
                Image(systemName: p.iconName)
                    .font(.system(size: 14, weight: .bold))
                Text(p.rawValue)
                    .font(.system(size: 12, weight: .semibold))
            }
            .foregroundColor(isSelected ? .white : p.color)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(isSelected ? p.color : p.color.opacity(0.12))
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    @ViewBuilder
    private func categoryOptionButton(_ cat: TaskCategory) -> some View {
        let isSelected = category == cat
        Button(action: { category = cat }) {
            HStack(spacing: 6) {
                Image(systemName: cat.iconName)
                    .font(.system(size: 12, weight: .semibold))
                Text(cat.rawValue)
                    .font(.system(size: 13, weight: isSelected ? .bold : .medium))
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .foregroundColor(isSelected ? .white : cat.themeColor)
            .background(
                Capsule()
                    .fill(isSelected ? cat.themeColor : cat.themeColor.opacity(0.12))
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    @ViewBuilder
    private func quickDateButton(_ label: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(label)
                .font(.caption.bold())
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(Color(UIColor.tertiarySystemFill))
                .foregroundColor(.primary)
                .clipShape(Capsule())
        }
        .buttonStyle(PlainButtonStyle())
    }
}
