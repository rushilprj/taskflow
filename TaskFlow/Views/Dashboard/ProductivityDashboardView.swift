//
//  ProductivityDashboardView.swift
//  TaskFlow Pro
//
//  Developed by rushil_prj
//  Source: https://github.com/rushilprj/taskflow
//

import SwiftUI

public struct ProductivityDashboardView: View {
    @EnvironmentObject private var taskViewModel: TaskViewModel
    @EnvironmentObject private var themeManager: ThemeManager
    
    public init() {}
    
    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Analytics & Focus")
                                .font(.caption.bold())
                                .foregroundColor(.secondary)
                                .textCase(.uppercase)
                            
                            Text("Productivity")
                                .font(.system(size: 28, weight: .heavy, design: .rounded))
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                    
                    // Circular Progress Banner
                    overallProgressCard
                        .padding(.horizontal, 20)
                    
                    // 4 Grid Stat Cards
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 14) {
                        statCard(
                            title: "Completed",
                            value: "\(taskViewModel.completedCount)",
                            icon: "checkmark.circle.fill",
                            color: Color.green
                        )
                        statCard(
                            title: "Pending",
                            value: "\(taskViewModel.pendingCount)",
                            icon: "hourglass.bottomhalf.filled",
                            color: Color.blue
                        )
                        statCard(
                            title: "Current Streak",
                            value: "\(taskViewModel.currentStreak) Days",
                            icon: "flame.fill",
                            color: Color.orange
                        )
                        statCard(
                            title: "Overdue",
                            value: "\(taskViewModel.overdueCount)",
                            icon: "exclamationmark.triangle.fill",
                            color: taskViewModel.overdueCount > 0 ? Color.red : Color.secondary
                        )
                    }
                    .padding(.horizontal, 20)
                    
                    // Category Distribution Breakdown
                    categoryBreakdownCard
                        .padding(.horizontal, 20)
                    
                    // Weekly Focus Heatmap/Dots
                    weeklyActivityCard
                        .padding(.horizontal, 20)
                    
                    // Pro Productivity Tip
                    proTipCard
                        .padding(.horizontal, 20)
                        .padding(.bottom, 30)
                }
            }
            .background(Color(UIColor.systemGroupedBackground).ignoresSafeArea())
            .navigationBarHidden(true)
        }
    }
    
    // MARK: - Overall Progress Card
    private var overallProgressCard: some View {
        HStack(spacing: 24) {
            ZStack {
                Circle()
                    .stroke(Color.primary.opacity(0.08), lineWidth: 10)
                    .frame(width: 86, height: 86)
                
                Circle()
                    .trim(from: 0.0, to: CGFloat(taskViewModel.completionRate))
                    .stroke(
                        themeManager.currentTheme.gradient,
                        style: StrokeStyle(lineWidth: 10, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
                    .frame(width: 86, height: 86)
                    .animation(.spring(response: 0.5, dampingFraction: 0.7), value: taskViewModel.completionRate)
                
                Text("\(Int(taskViewModel.completionRate * 100))%")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text("Daily Completion")
                    .font(.headline.bold())
                
                Text(completionRateSubtitle)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(UIColor.secondarySystemGroupedBackground))
                .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 3)
        )
    }
    
    private var completionRateSubtitle: String {
        let rate = taskViewModel.completionRate
        if rate == 1.0 {
            return "Incredible! All tasks finished! 🌟"
        } else if rate >= 0.7 {
            return "Crushing it! Almost done for today."
        } else if rate >= 0.3 {
            return "Solid momentum. Keep pushing!"
        } else {
            return "Time to take on your highest priority."
        }
    }
    
    // MARK: - Stat Card Helper
    private func statCard(title: String, value: String, icon: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Circle()
                    .fill(color.opacity(0.12))
                    .frame(width: 34, height: 34)
                    .overlay(
                        Image(systemName: icon)
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(color)
                    )
                Spacer()
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text(value)
                    .font(.system(size: 24, weight: .heavy, design: .rounded))
                    .foregroundColor(.primary)
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(UIColor.secondarySystemGroupedBackground))
                .shadow(color: Color.black.opacity(0.03), radius: 6, x: 0, y: 2)
        )
    }
    
    // MARK: - Category Breakdown
    private var categoryBreakdownCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Category Distribution")
                .font(.headline.bold())
            
            VStack(spacing: 12) {
                ForEach(taskViewModel.categoryDistribution, id: \.0) { item in
                    let cat = item.0
                    let count = item.1
                    let ratio = item.2
                    
                    VStack(spacing: 4) {
                        HStack {
                            Image(systemName: cat.iconName)
                                .font(.system(size: 12))
                                .foregroundColor(cat.themeColor)
                            Text(cat.rawValue)
                                .font(.system(size: 13, weight: .semibold))
                            Spacer()
                            Text("\(count) tasks (\(Int(ratio * 100))%)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                Capsule()
                                    .fill(Color.primary.opacity(0.06))
                                    .frame(height: 7)
                                
                                Capsule()
                                    .fill(cat.themeColor)
                                    .frame(width: max(8, geo.size.width * CGFloat(ratio)), height: 7)
                            }
                        }
                        .frame(height: 7)
                    }
                }
            }
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(UIColor.secondarySystemGroupedBackground))
                .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 3)
        )
    }
    
    // MARK: - Weekly Activity
    private var weeklyActivityCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Weekly Habit Tracker")
                .font(.headline.bold())
            
            HStack(spacing: 0) {
                let days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
                ForEach(Array(days.enumerated()), id: \.offset) { index, day in
                    VStack(spacing: 8) {
                        Text(day)
                            .font(.caption2.bold())
                            .foregroundColor(.secondary)
                        
                        ZStack {
                            Circle()
                                .fill(index <= 3 ? themeManager.currentTheme.primaryColor : Color.primary.opacity(0.08))
                                .frame(width: 32, height: 32)
                            
                            if index <= 3 {
                                Image(systemName: "checkmark")
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(UIColor.secondarySystemGroupedBackground))
                .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 3)
        )
    }
    
    // MARK: - Pro Tip Card
    private var proTipCard: some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: "sparkles")
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(.yellow)
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Productivity Insight")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.primary)
                
                Text("Tackling high-priority tasks before noon increases your chance of finishing all daily goals by 42%.")
                    .font(.footnote)
                    .foregroundColor(.secondary)
                    .lineSpacing(2)
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color.yellow.opacity(0.12))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.yellow.opacity(0.3), lineWidth: 1)
        )
    }
}
