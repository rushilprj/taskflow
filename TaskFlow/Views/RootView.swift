//
//  RootView.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import SwiftUI

public struct RootView: View {
    @EnvironmentObject private var authViewModel: AuthViewModel
    @EnvironmentObject private var themeManager: ThemeManager
    
    public init() {}
    
    public var body: some View {
        Group {
            if authViewModel.isAuthenticated {
                MainTabView()
                    .transition(.asymmetric(
                        insertion: .opacity.combined(with: .scale(scale: 0.98)),
                        removal: .opacity
                    ))
            } else {
                LoginView()
                    .transition(.asymmetric(
                        insertion: .opacity,
                        removal: .opacity.combined(with: .scale(scale: 1.02))
                    ))
            }
        }
        .preferredColorScheme(themeManager.currentAppearance.colorScheme)
        .animation(.easeInOut(duration: 0.35), value: authViewModel.isAuthenticated)
    }
}
