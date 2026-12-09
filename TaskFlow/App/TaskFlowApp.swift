//
//  TaskFlowApp.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import SwiftUI

@main
struct TaskFlowApp: App {
    @StateObject private var authViewModel = AuthViewModel()
    @StateObject private var taskViewModel = TaskViewModel()
    @StateObject private var themeManager = ThemeManager()
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(authViewModel)
                .environmentObject(taskViewModel)
                .environmentObject(themeManager)
        }
    }
}
