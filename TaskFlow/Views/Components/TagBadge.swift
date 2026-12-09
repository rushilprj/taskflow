//
//  TagBadge.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import SwiftUI

public struct PriorityBadge: View {
    public let priority: Priority
    
    public init(priority: Priority) {
        self.priority = priority
    }
    
    public var body: some View {
        HStack(spacing: 4) {
            Image(systemName: priority.iconName)
                .font(.system(size: 10, weight: .bold))
            Text(priority.rawValue)
                .font(.system(size: 11, weight: .bold))
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .foregroundColor(priority.color)
        .background(priority.color.opacity(0.12))
        .clipShape(Capsule())
    }
}

public struct CategoryBadge: View {
    public let category: TaskCategory
    
    public init(category: TaskCategory) {
        self.category = category
    }
    
    public var body: some View {
        HStack(spacing: 4) {
            Image(systemName: category.iconName)
                .font(.system(size: 10, weight: .semibold))
            Text(category.rawValue)
                .font(.system(size: 11, weight: .medium))
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .foregroundColor(category.themeColor)
        .background(category.themeColor.opacity(0.12))
        .clipShape(Capsule())
    }
}

public struct TagChip: View {
    public let text: String
    
    public init(text: String) {
        self.text = text
    }
    
    public var body: some View {
        Text("#\(text)")
            .font(.system(size: 11, weight: .medium))
            .foregroundColor(.secondary)
            .padding(.horizontal, 7)
            .padding(.vertical, 3)
            .background(Color(UIColor.tertiarySystemFill))
            .clipShape(Capsule())
    }
}
