import SwiftUI

public struct SettingsView: View {
    @EnvironmentObject private var authViewModel: AuthViewModel
    @EnvironmentObject private var taskViewModel: TaskViewModel
    @EnvironmentObject private var themeManager: ThemeManager
    
    @State private var showingLogoutAlert: Bool = false
    @State private var showingResetAlert: Bool = false
    @State private var biometricEnabled: Bool = true
    @State private var hapticsEnabled: Bool = true
    @State private var soundsEnabled: Bool = true
    
    public init() {}
    
    public var body: some View {
        NavigationStack {
            Form {
                // User Profile Header
                Section {
                    HStack(spacing: 16) {
                        Circle()
                            .fill(themeManager.currentTheme.gradient)
                            .frame(width: 58, height: 58)
                            .overlay(
                                Text(authViewModel.currentUser?.avatarInitials ?? "TF")
                                    .font(.system(size: 22, weight: .heavy, design: .rounded))
                                    .foregroundColor(.white)
                            )
                            .shadow(color: themeManager.currentTheme.primaryColor.opacity(0.3), radius: 6, y: 3)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            HStack(spacing: 6) {
                                Text(authViewModel.currentUser?.name ?? "Alex Morgan")
                                    .font(.headline.bold())
                                
                                if authViewModel.currentUser?.isPro == true {
                                    Text("PRO")
                                        .font(.system(size: 10, weight: .black))
                                        .padding(.horizontal, 6)
                                        .padding(.vertical, 2)
                                        .background(
                                            LinearGradient(
                                                colors: [Color.yellow, Color.orange],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                        .foregroundColor(.white)
                                        .clipShape(Capsule())
                                }
                            }
                            
                            Text(authViewModel.currentUser?.email ?? "alex.morgan@taskflow.pro")
                                .font(.footnote)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                } footer: {
                    Text("Developed by rushil_prj • TaskFlow Pro")
                }
                
                // Appearance Settings
                Section("Appearance") {
                    Picker("Appearance Mode", selection: $themeManager.currentAppearance) {
                        ForEach(AppearanceMode.allCases) { mode in
                            Text(mode.rawValue).tag(mode)
                        }
                    }
                    .pickerStyle(.segmented)
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Accent Palette")
                            .font(.subheadline.weight(.semibold))
                        
                        HStack(spacing: 12) {
                            ForEach(AppTheme.allCases) { theme in
                                let isSelected = themeManager.currentTheme == theme
                                Button(action: {
                                    withAnimation { themeManager.currentTheme = theme }
                                }) {
                                    Circle()
                                        .fill(theme.gradient)
                                        .frame(width: 36, height: 36)
                                        .overlay(
                                            Circle()
                                                .stroke(Color.primary, lineWidth: isSelected ? 2.5 : 0)
                                                .scaleEffect(isSelected ? 1.2 : 1.0)
                                        )
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
                
                // Preferences
                Section("Preferences") {
                    Toggle("Face ID / Biometric Lock", isOn: $biometricEnabled)
                    Toggle("Haptic Feedback", isOn: $hapticsEnabled)
                    Toggle("Sound Effects", isOn: $soundsEnabled)
                }
                
                // Data Management
                Section("Data Management") {
                    Button(action: {
                        taskViewModel.clearCompletedTasks()
                    }) {
                        HStack {
                            Image(systemName: "checkmark.circle")
                                .foregroundColor(.blue)
                            Text("Clear Completed Tasks")
                                .foregroundColor(.primary)
                            Spacer()
                            Text("\(taskViewModel.completedCount)")
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Button(action: {
                        showingResetAlert = true
                    }) {
                        HStack {
                            Image(systemName: "arrow.counterclockwise")
                                .foregroundColor(.orange)
                            Text("Reset to Starter Demo Tasks")
                                .foregroundColor(.primary)
                        }
                    }
                }
                
                // App Information
                Section {
                    HStack {
                        Text("Developer")
                        Spacer()
                        Text("rushil_prj")
                            .font(.subheadline.weight(.semibold))
                            .foregroundColor(themeManager.currentTheme.primaryColor)
                    }
                    HStack {
                        Text("App Version")
                        Spacer()
                        Text("1.0.0 (Build 27)")
                            .foregroundColor(.secondary)
                    }
                    HStack {
                        Text("Architecture")
                        Spacer()
                        Text("SwiftUI • Clean MVVM")
                            .foregroundColor(.secondary)
                    }
                    if let repoURL = URL(string: "https://github.com/rushilprj/taskflow") {
                        Link(destination: repoURL) {
                            HStack {
                                Text("GitHub Source")
                                    .foregroundColor(.primary)
                                Spacer()
                                Text("rushilprj/taskflow")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                    if let siteURL = URL(string: "https://rushilprj.vercel.app") {
                        Link(destination: siteURL) {
                            HStack {
                                Text("Portfolio")
                                    .foregroundColor(.primary)
                                Spacer()
                                Text("rushilprj.vercel.app")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                } header: {
                    Text("About")
                } footer: {
                    Text("Developed by rushil_prj • Source on GitHub")
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.top, 4)
                }
                
                // Logout Section
                Section {
                    Button(role: .destructive, action: {
                        showingLogoutAlert = true
                    }) {
                        HStack {
                            Spacer()
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                                .font(.system(size: 15, weight: .bold))
                            Text("Log Out")
                                .font(.system(size: 16, weight: .bold))
                            Spacer()
                        }
                        .foregroundColor(.red)
                    }
                }
            }
            .navigationTitle("Settings")
            .alert("Log Out", isPresented: $showingLogoutAlert) {
                Button("Cancel", role: .cancel) {}
                Button("Log Out", role: .destructive) {
                    withAnimation {
                        authViewModel.signOut()
                    }
                }
            } message: {
                Text("Are you sure you want to log out of your account?")
            }
            .alert("Reset Demo Tasks", isPresented: $showingResetAlert) {
                Button("Cancel", role: .cancel) {}
                Button("Reset", role: .destructive) {
                    taskViewModel.resetToDemoData()
                }
            } message: {
                Text("This will replace your current tasks with the curated starter demo tasks.")
            }
        }
    }
}
