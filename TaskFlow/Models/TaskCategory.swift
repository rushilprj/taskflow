//
//  TaskCategory.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import SwiftUI

public enum TaskCategory: String, Codable, CaseIterable, Identifiable {
    case work = "Work"
    case personal = "Personal"
    case health = "Health & Fitness"
    case finance = "Finance"
    case study = "Learning"
    case shopping = "Shopping"
    case ideas = "Ideas"
    
    public var id: String { rawValue }
    
    public var iconName: String {
        switch self {
        case .work: return "briefcase.fill"
        case .personal: return "person.fill"
        case .health: return "figure.run"
        case .finance: return "banknote.fill"
        case .study: return "book.fill"
        case .shopping: return "cart.fill"
        case .ideas: return "lightbulb.fill"
        }
    }
    
    public var themeColor: Color {
        switch self {
        case .work: return Color.indigo
        case .personal: return Color.blue
        case .health: return Color.green
        case .finance: return Color.mint
        case .study: return Color.orange
        case .shopping: return Color.pink
        case .ideas: return Color.yellow
        }
    }
}
