//
//  LoginView.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import SwiftUI

public struct LoginView: View {
    @EnvironmentObject private var authViewModel: AuthViewModel
    @EnvironmentObject private var themeManager: ThemeManager
    
    @State private var isSignUpMode: Bool = false
    @State private var nameText: String = ""
    @State private var emailText: String = ""
    @State private var passwordText: String = ""
    
    public init() {}
    
    public var body: some View {
        NavigationStack {
            ZStack {
                // Background subtle mesh gradient
                Color(UIColor.systemGroupedBackground)
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    Spacer().frame(height: 20)
                    
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 24) {
                            // Brand Header
                            VStack(spacing: 12) {
                                ZStack {
                                    Circle()
                                        .fill(themeManager.currentTheme.gradient)
                                        .frame(width: 84, height: 84)
                                        .blur(radius: 12)
                                        .opacity(0.6)
                                    
                                    Circle()
                                        .fill(themeManager.currentTheme.gradient)
                                        .frame(width: 76, height: 76)
                                        .shadow(color: themeManager.currentTheme.primaryColor.opacity(0.3), radius: 10, y: 5)
                                    
                                    Image(systemName: "checkmark.seal.fill")
                                        .font(.system(size: 38, weight: .bold))
                                        .foregroundColor(.white)
                                }
                                
                                Text("TaskFlow Pro")
                                    .font(.system(size: 28, weight: .heavy, design: .rounded))
                                    .foregroundColor(.primary)
                                
                                Text("Focus on what matters. Accomplish more.")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                    .multilineTextAlignment(.center)
                            }
                            .padding(.top, 10)
                            
                            // Auth Card
                            VStack(spacing: 18) {
                                // Mode Switcher
                                HStack(spacing: 0) {
                                    modeButton(title: "Sign In", active: !isSignUpMode) {
                                        withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                                            isSignUpMode = false
                                            authViewModel.errorMessage = nil
                                        }
                                    }
                                    modeButton(title: "Create Account", active: isSignUpMode) {
                                        withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                                            isSignUpMode = true
                                            authViewModel.errorMessage = nil
                                        }
                                    }
                                }
                                .padding(4)
                                .background(Color(UIColor.tertiarySystemFill))
                                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                                
                                // Fields
                                VStack(spacing: 14) {
                                    if isSignUpMode {
                                        CustomTextField(
                                            icon: "person.fill",
                                            placeholder: "Full Name",
                                            text: $nameText
                                        )
                                        .transition(.opacity.combined(with: .move(edge: .top)))
                                    }
                                    
                                    CustomTextField(
                                        icon: "envelope.fill",
                                        placeholder: "Email Address",
                                        text: $emailText
                                    )
                                    
                                    CustomTextField(
                                        icon: "lock.fill",
                                        placeholder: "Password",
                                        text: $passwordText,
                                        isSecure: true
                                    )
                                }
                                
                                // Error Message
                                if let error = authViewModel.errorMessage {
                                    HStack(spacing: 8) {
                                        Image(systemName: "exclamationmark.circle.fill")
                                            .foregroundColor(.red)
                                        Text(error)
                                            .font(.footnote)
                                            .foregroundColor(.red)
                                        Spacer()
                                    }
                                    .padding(.horizontal, 4)
                                    .transition(.opacity)
                                }
                                
                                // Submit Button
                                PrimaryButton(
                                    title: isSignUpMode ? "Create Account" : "Sign In",
                                    icon: isSignUpMode ? "person.crop.circle.badge.plus" : "arrow.right.circle.fill",
                                    isLoading: authViewModel.isLoading,
                                    gradient: themeManager.currentTheme.gradient
                                ) {
                                    if isSignUpMode {
                                        authViewModel.signUp(name: nameText, email: emailText, password: passwordText)
                                    } else {
                                        authViewModel.signIn(email: emailText, password: passwordText)
                                    }
                                }
                                .padding(.top, 4)
                                
                                // Divider
                                HStack {
                                    Rectangle().fill(Color.secondary.opacity(0.2)).frame(height: 1)
                                    Text("OR").font(.caption2.bold()).foregroundColor(.secondary).padding(.horizontal, 8)
                                    Rectangle().fill(Color.secondary.opacity(0.2)).frame(height: 1)
                                }
                                .padding(.vertical, 4)
                                
                                // Quick Demo Login (Fast access for reviewers)
                                Button(action: {
                                    authViewModel.quickDemoLogin()
                                }) {
                                    HStack(spacing: 10) {
                                        Image(systemName: "bolt.fill")
                                            .font(.system(size: 15, weight: .bold))
                                            .foregroundColor(.orange)
                                        Text("Quick Demo Sign In (Pro Tier)")
                                            .font(.system(size: 15, weight: .semibold))
                                            .foregroundColor(.primary)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 48)
                                    .background(Color(UIColor.tertiarySystemFill))
                                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                                            .stroke(Color.orange.opacity(0.4), lineWidth: 1)
                                    )
                                }
                                .buttonStyle(ScaleButtonStyle())
                            }
                            .padding(20)
                            .background(
                                RoundedRectangle(cornerRadius: 22, style: .continuous)
                                    .fill(Color(UIColor.secondarySystemGroupedBackground))
                                    .shadow(color: Color.black.opacity(0.06), radius: 15, x: 0, y: 6)
                            )
                            .padding(.horizontal, 20)
                            
                            // Security Note
                            HStack(spacing: 16) {
                                Label("Face ID Ready", systemImage: "faceid")
                                Label("Encrypted", systemImage: "lock.shield.fill")
                            }
                            .font(.caption)
                            .foregroundColor(.secondary)
                            
                            // Developer Attribution
                            HStack(spacing: 6) {
                                Image(systemName: "chevron.left.forwardslash.chevron.right")
                                    .font(.caption2.bold())
                                    .foregroundColor(themeManager.currentTheme.primaryColor)
                                Text("Developed by ")
                                    .foregroundColor(.secondary)
                                + Text("rushil_prj")
                                    .fontWeight(.semibold)
                                    .foregroundColor(themeManager.currentTheme.primaryColor)
                            }
                            .font(.caption)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 7)
                            .background(themeManager.currentTheme.primaryColor.opacity(0.12))
                            .clipShape(Capsule())
                            .padding(.bottom, 24)
                        }
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
    
    @ViewBuilder
    private func modeButton(title: String, active: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: active ? .bold : .medium))
                .foregroundColor(active ? .primary : .secondary)
                .frame(maxWidth: .infinity)
                .frame(height: 38)
                .background(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(active ? Color(UIColor.secondarySystemGroupedBackground) : Color.clear)
                        .shadow(color: active ? Color.black.opacity(0.08) : Color.clear, radius: 4, x: 0, y: 2)
                )
        }
    }
}
