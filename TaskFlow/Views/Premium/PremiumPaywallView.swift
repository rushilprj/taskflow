//
//  PremiumPaywallView.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import SwiftUI

public struct PremiumPaywallView: View {
    @EnvironmentObject private var authViewModel: AuthViewModel
    @EnvironmentObject private var themeManager: ThemeManager
    
    @State private var isAnnual: Bool = true
    @State private var showSuccessAlert: Bool = false
    
    public init() {}
    
    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Header Crown Animation
                    VStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color.yellow, Color.orange],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 84, height: 84)
                                .blur(radius: 14)
                                .opacity(0.6)
                            
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color.yellow, Color.orange],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 76, height: 76)
                                .shadow(color: Color.orange.opacity(0.4), radius: 10, y: 5)
                            
                            Image(systemName: "crown.fill")
                                .font(.system(size: 38, weight: .bold))
                                .foregroundColor(.white)
                        }
                        .padding(.top, 16)
                        
                        Text("TaskFlow Pro")
                            .font(.system(size: 30, weight: .heavy, design: .rounded))
                        
                        Text("Supercharge your focus with limitless productivity tools.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 30)
                    }
                    
                    // Features List Card
                    VStack(spacing: 16) {
                        featureRow(icon: "infinity", title: "Unlimited Tasks & Projects", subtitle: "No caps on categories, tags, or archive.")
                        featureRow(icon: "chart.line.uptrend.xyaxis", title: "Deep Analytics & Streaks", subtitle: "Visual completion rates and weekly trends.")
                        featureRow(icon: "icloud.fill", title: "Instant Cloud Backup", subtitle: "Real-time sync across your iPhone, iPad, and Mac.")
                        featureRow(icon: "paintbrush.fill", title: "Exclusive Themes & Icons", subtitle: "5 luxury handcrafted app appearance palettes.")
                        featureRow(icon: "faceid", title: "Biometric App Lock", subtitle: "Secure your confidential thoughts with Face ID.")
                    }
                    .padding(20)
                    .background(
                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                            .fill(Color(UIColor.secondarySystemGroupedBackground))
                            .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 4)
                    )
                    .padding(.horizontal, 20)
                    
                    // Plan Selector
                    HStack(spacing: 14) {
                        planCard(
                            title: "Annual",
                            price: "$39.99 / yr",
                            savings: "SAVE 40%",
                            selected: isAnnual
                        ) {
                            withAnimation { isAnnual = true }
                        }
                        
                        planCard(
                            title: "Monthly",
                            price: "$5.99 / mo",
                            savings: nil,
                            selected: !isAnnual
                        ) {
                            withAnimation { isAnnual = false }
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    // Purchase CTA
                    if authViewModel.currentUser?.isPro == true {
                        HStack(spacing: 8) {
                            Image(systemName: "checkmark.seal.fill")
                                .foregroundColor(.green)
                            Text("You are an Active Pro Member")
                                .font(.headline.bold())
                                .foregroundColor(.green)
                        }
                        .padding(.vertical, 14)
                        .frame(maxWidth: .infinity)
                        .background(Color.green.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .padding(.horizontal, 20)
                    } else {
                        Button(action: {
                            authViewModel.upgradeToPro()
                            showSuccessAlert = true
                        }) {
                            HStack(spacing: 8) {
                                Image(systemName: "crown.fill")
                                    .font(.system(size: 16, weight: .bold))
                                Text(isAnnual ? "Unlock Pro — 7-Day Free Trial" : "Unlock Pro Monthly")
                                    .font(.system(size: 16, weight: .bold))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 52)
                            .background(
                                LinearGradient(
                                    colors: [Color.orange, Color.red],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                            .shadow(color: Color.orange.opacity(0.4), radius: 10, x: 0, y: 5)
                        }
                        .buttonStyle(ScaleButtonStyle())
                        .padding(.horizontal, 20)
                    }
                    
                    Text("Auto-renews periodically. Cancel anytime in App Store settings.")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                        .padding(.bottom, 24)
                }
            }
            .background(Color(UIColor.systemGroupedBackground).ignoresSafeArea())
            .navigationBarHidden(true)
            .alert("Welcome to TaskFlow Pro! 🎉", isPresented: $showSuccessAlert) {
                Button("Let's Go!", role: .cancel) {}
            } message: {
                Text("All premium themes, limitless projects, and advanced analytics are now unlocked on your account.")
            }
        }
    }
    
    @ViewBuilder
    private func featureRow(icon: String, title: String, subtitle: String) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Circle()
                .fill(Color.orange.opacity(0.12))
                .frame(width: 36, height: 36)
                .overlay(
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.orange)
                )
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.primary)
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Spacer()
        }
    }
    
    @ViewBuilder
    private func planCard(title: String, price: String, savings: String?, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: 6) {
                if let savings = savings {
                    Text(savings)
                        .font(.system(size: 10, weight: .black))
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color.orange)
                        .foregroundColor(.white)
                        .clipShape(Capsule())
                } else {
                    Spacer().frame(height: 14)
                }
                
                Text(title)
                    .font(.headline.bold())
                    .foregroundColor(.primary)
                
                Text(price)
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(Color(UIColor.secondarySystemGroupedBackground))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(selected ? Color.orange : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}
