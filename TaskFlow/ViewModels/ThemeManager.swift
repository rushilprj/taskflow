//
//  ThemeManager.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import SwiftUI
import Combine

public enum AppTheme: String, CaseIterable, Identifiable {
    case indigo = "Indigo Classic"
    case royalPurple = "Royal Purple"
    case emerald = "Emerald Green"
    case sunset = "Sunset Amber"
    case rose = "Rose Gold"
    
    public var id: String { rawValue }
    
    public var primaryColor: Color {
        switch self {
        case .indigo: return Color(red: 0.38, green: 0.38, blue: 0.98)
        case .royalPurple: return Color(red: 0.58, green: 0.28, blue: 0.95)
        case .emerald: return Color(red: 0.12, green: 0.72, blue: 0.53)
        case .sunset: return Color(red: 0.98, green: 0.45, blue: 0.25)
        case .rose: return Color(red: 0.92, green: 0.35, blue: 0.58)
        }
    }
    
    public var secondaryColor: Color {
        switch self {
        case .indigo: return Color(red: 0.25, green: 0.55, blue: 0.98)
        case .royalPurple: return Color(red: 0.85, green: 0.45, blue: 0.98)
        case .emerald: return Color(red: 0.30, green: 0.85, blue: 0.75)
        case .sunset: return Color(red: 0.99, green: 0.72, blue: 0.30)
        case .rose: return Color(red: 0.98, green: 0.65, blue: 0.75)
        }
    }
    
    public var gradient: LinearGradient {
        LinearGradient(
            colors: [primaryColor, secondaryColor],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

public enum AppearanceMode: String, CaseIterable, Identifiable {
    case system = "System"
    case light = "Light"
    case dark = "Dark"
    
    public var id: String { rawValue }
    
    public var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}

public class ThemeManager: ObservableObject {
    @AppStorage("selected_app_theme") private var savedTheme: String = AppTheme.indigo.rawValue
    @AppStorage("selected_appearance_mode") private var savedMode: String = AppearanceMode.system.rawValue
    
    @Published public var currentTheme: AppTheme = .indigo {
        didSet {
            savedTheme = currentTheme.rawValue
        }
    }
    
    @Published public var currentAppearance: AppearanceMode = .system {
        didSet {
            savedMode = currentAppearance.rawValue
        }
    }
    
    public init() {
        if let theme = AppTheme(rawValue: savedTheme) {
            self.currentTheme = theme
        }
        if let mode = AppearanceMode(rawValue: savedMode) {
            self.currentAppearance = mode
        }
    }
}
