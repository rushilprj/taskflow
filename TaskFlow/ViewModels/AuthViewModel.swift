//
//  AuthViewModel.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import SwiftUI
import Combine

public class AuthViewModel: ObservableObject {
    @Published public var isAuthenticated: Bool = false
    @Published public var currentUser: User? = nil
    @Published public var isLoading: Bool = false
    @Published public var errorMessage: String? = nil
    
    private let userDefaultsKey = "taskflow_current_user_session"
    
    public init() {
        loadSavedSession()
    }
    
    private func loadSavedSession() {
        if let data = UserDefaults.standard.data(forKey: userDefaultsKey),
           let user = try? JSONDecoder().decode(User.self, from: data) {
            self.currentUser = user
            self.isAuthenticated = true
        }
    }
    
    private func persistSession(user: User) {
        if let data = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(data, forKey: userDefaultsKey)
        }
        self.currentUser = user
        self.isAuthenticated = true
    }
    
    public func signIn(email: String, password: String) {
        errorMessage = nil
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedEmail.isEmpty, !password.isEmpty else {
            errorMessage = "Please enter both email and password."
            return
        }
        
        guard trimmedEmail.contains("@") && trimmedEmail.contains(".") else {
            errorMessage = "Please enter a valid email address."
            return
        }
        
        guard password.count >= 6 else {
            errorMessage = "Password must be at least 6 characters."
            return
        }
        
        isLoading = true
        
        // Simulate network latency for authentic feel
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) { [weak self] in
            guard let self = self else { return }
            self.isLoading = false
            let derivedName = trimmedEmail.components(separatedBy: "@").first?.capitalized ?? "Alex Morgan"
            let user = User(
                name: derivedName,
                email: trimmedEmail,
                isPro: true
            )
            self.persistSession(user: user)
        }
    }
    
    public func signUp(name: String, email: String, password: String) {
        errorMessage = nil
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedName.isEmpty else {
            errorMessage = "Please enter your full name."
            return
        }
        
        guard !trimmedEmail.isEmpty, trimmedEmail.contains("@") else {
            errorMessage = "Please enter a valid email address."
            return
        }
        
        guard password.count >= 6 else {
            errorMessage = "Password must be at least 6 characters."
            return
        }
        
        isLoading = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) { [weak self] in
            guard let self = self else { return }
            self.isLoading = false
            let user = User(
                name: trimmedName,
                email: trimmedEmail,
                isPro: false
            )
            self.persistSession(user: user)
        }
    }
    
    public func quickDemoLogin() {
        errorMessage = nil
        isLoading = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { [weak self] in
            guard let self = self else { return }
            self.isLoading = false
            let demoUser = User(
                id: "demo-user-101",
                name: "Alex Morgan",
                email: "alex.morgan@taskflow.pro",
                isPro: true,
                joinedDate: Calendar.current.date(byAdding: .month, value: -3, to: Date()) ?? Date()
            )
            self.persistSession(user: demoUser)
        }
    }
    
    public func signOut() {
        UserDefaults.standard.removeObject(forKey: userDefaultsKey)
        self.currentUser = nil
        self.isAuthenticated = false
        self.errorMessage = nil
    }
    
    public func upgradeToPro() {
        guard var user = currentUser else { return }
        user.isPro = true
        persistSession(user: user)
    }
}
