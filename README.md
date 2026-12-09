# TaskFlow Pro — Native SwiftUI iOS Application

> **Developed by [`rushil_prj`](https://rushilprj.vercel.app)** · GitHub: [`@rushilprj`](https://github.com/rushilprj) · Built in 2 Days

A full-featured, luxury-grade To-Do & Productivity app crafted with **SwiftUI** and modern iOS architecture.

---

## 🌟 Key Features

### 1. 🔐 Authentication & Session Flow
* **Modern Auth Screen**: Switch between **Sign In** and **Create Account** with smooth spring animations.
* **⚡ One-Tap Demo Sign In**: Instant test login as `Alex Morgan (Pro Member)` without needing to enter credentials.
* **Session Persistence**: Auto-saves user session in `UserDefaults` — stays logged in on app relaunch.
* **Secure Log Out**: Confirmation alert dialog in Settings with smooth view transitions back to Login.

### 2. 📋 Full-Featured Task Management
* **Smart Organization**:
  * 4 Priorities with distinct badges & icons: `Urgent`, `High`, `Medium`, `Low`.
  * 7 Color-coded Categories: `Work`, `Personal`, `Health & Fitness`, `Finance`, `Learning`, `Shopping`, `Ideas`.
* **Due Dates & Scheduling**:
  * Quick date presets: *Today*, *Tomorrow*, *Next Week*.
  * Formatted relative badges (*Today at 4:00 PM*, *Tomorrow*, *Overdue* in red).
* **Tags System**: Add interactive hashtag chips (`#iOS`, `#Design`, `#Fitness`).
* **Pinning**: Pin critical tasks to always stay at the top of the list.
* **Search & Filter**:
  * Instant search across titles, notes, and tags.
  * Segmented filter pills: `All`, `Today`, `Upcoming`, `Priority`, `Done`.
  * Category horizontal scroll filter.
  * Multi-attribute sorting: By *Due Date*, *Priority*, *Title*, or *Date Created*.
* **Interactive UI**:
  * Bouncing checkbox with celebratory completion animation and strikethrough.
  * Swipe actions: Leading swipe to complete/pin, trailing swipe to edit/delete.
  * Context menu on long-press.
  * Floating Action Button (FAB) with theme gradient glow.

### 3. 📊 Productivity & Analytics Dashboard
* **Daily Completion Ring**: Animated circular progress bar with dynamic completion percentage.
* **Metric Cards**: Quick glance at *Completed*, *Pending*, *Streak Days*, and *Overdue*.
* **Category Distribution**: Visual progress breakdown showing task load per category.
* **Weekly Habit Tracker**: Dot matrix for Monday through Sunday.
* **Pro Productivity Insight**: Motivational context-aware tips.

### 4. 👑 Premium "TaskFlow Pro" Tier
* **Paywall Showcase**: Glowing gold crown design highlighting Pro features (Unlimited lists, Cloud sync simulation, Biometric lock, Custom palettes).
* **Flexible Billing**: Annual (Save 40%) vs. Monthly plan cards.
* **Interactive Upgrade**: One-tap upgrade with instant status elevation and badge unlocking.

### 5. ⚙️ Settings & Customization
* **Profile Card**: Displays user initials avatar, email, and gold PRO badge.
* **5 Luxury Themes**:
  * Indigo Classic
  * Royal Purple
  * Emerald Green
  * Sunset Amber
  * Rose Gold
* **Appearance Switcher**: System, Light, and Dark mode support.
* **Preferences**: Toggle Biometrics (Face ID), Haptics, and Sound Effects.
* **Data Tools**: Clear completed tasks, or reset to starter demo tasks.
* **Log Out**: Securely clears session and returns to login.

---

## 🚀 How to Open and Run in Xcode

1. Open **Xcode** on your Mac.
2. In Xcode, choose **File > Open...** (or press `⌘ + O`).
3. Select the project folder or project file:
   ```
   ./TaskFlow.xcodeproj
   ```
4. Choose an iOS Simulator (e.g., **iPhone 16 Pro** or **iPhone 17**).
5. Press **Run** (`⌘ + R`).

---

## 📂 Project Architecture

```
TaskFlow/
├── TaskFlow.xcodeproj/          # Native Xcode Project
├── TaskFlow/
│   ├── App/
│   │   └── TaskFlowApp.swift    # App Entrypoint & Dependency Injection
│   ├── Models/
│   │   ├── Priority.swift       # Priority Enum & Styling
│   │   ├── TaskCategory.swift   # Category Enum & Theme Colors
│   │   ├── TaskItem.swift       # Core Task Entity & Due Date Logic
│   │   └── User.swift           # User Model & Pro Tier Flags
│   ├── ViewModels/
│   │   ├── AuthViewModel.swift  # Authentication & Session Persistence
│   │   ├── TaskViewModel.swift  # Task CRUD, Search, Filters & Analytics
│   │   └── ThemeManager.swift   # Dynamic Color Palette & Dark/Light Mode
│   ├── Views/
│   │   ├── RootView.swift       # Conditional Router (Auth vs Main)
│   │   ├── MainTabView.swift    # 4-Tab Navigation Coordinator
│   │   ├── Authentication/
│   │   │   └── LoginView.swift  # Login, Registration & Demo Sign-In
│   │   ├── Tasks/
│   │   │   ├── TaskListView.swift    # Task Feed, Search, Filters & FAB
│   │   │   ├── TaskRowView.swift     # Interactive Task Card & Swipes
│   │   │   └── TaskEditorSheet.swift # Add / Edit Modal Form
│   │   ├── Dashboard/
│   │   │   └── ProductivityDashboardView.swift # Analytics & Rings
│   │   ├── Premium/
│   │   │   └── PremiumPaywallView.swift        # Pro Features & Plans
│   │   ├── Settings/
│   │   │   └── SettingsView.swift    # Appearance, Data & Logout
│   │   └── Components/
│   │       ├── CustomTextField.swift # Styled Input Field
│   │       ├── GlassCard.swift       # Modern Card Container
│   │       ├── PrimaryButton.swift   # Scale Animation Button
│   │       └── TagBadge.swift        # Category & Priority Badges
│   └── Resources/
│       └── Assets.xcassets/          # App Icons and Accent Colors
```

---

## 👨‍💻 Developer & Credits

* **Developer:** **rushil_prj** (Rushil Prajapati)
* **GitHub:** [@rushilprj](https://github.com/rushilprj)
* **Source Repository:** [github.com/rushilprj/taskflow](https://github.com/rushilprj/taskflow)
* **Case Study & Portfolio:** [rushilprj.vercel.app/projects/taskflow](https://rushilprj.vercel.app/projects/taskflow)

> **Developed by `rushil_prj`** · Released under the [MIT License](LICENSE) © 2026 `rushil_prj`.
