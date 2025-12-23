// LaunchpadMenu.swift - Native macOS implementation
// macOS Launchpad-style 3-section launcher
// Phase 1.2 Enhancement: Apps + Features + System sections

import SwiftUI

struct FeatureItem: Identifiable {
    let id: String
    let icon: String
    let label: String
    let color: Color
    let description: String
    let shortcut: String?
}

struct AppItem: Identifiable {
    let id: String
    let icon: String
    let name: String
}

struct LaunchpadMenu: View {
    @Binding var isOpen: Bool
    @State private var hoveredId: String? = nil
    @State private var scale: CGFloat = 0.8
    @State private var opacity: Double = 0

    let apps: [AppItem]
    var onActionSelect: (String) -> Void
    var onLaunchApp: (AppItem) -> Void

    // Section 2: Features (7 items)
    let featureItems = [
        FeatureItem(id: "designer", icon: "square.grid.3x3", label: "Designer", color: Color(red: 0.23, green: 0.51, blue: 0.96), description: "Create custom widgets", shortcut: nil),
        FeatureItem(id: "create", icon: "sparkles", label: "Create", color: Color(red: 0.55, green: 0.36, blue: 0.96), description: "Build new workflows", shortcut: nil),
        FeatureItem(id: "library", icon: "books.vertical", label: "Library", color: Color(red: 0.93, green: 0.28, blue: 0.60), description: "Browse widget templates", shortcut: nil),
        FeatureItem(id: "organize", icon: "square.grid.3x3", label: "Organize", color: Color(red: 0.06, green: 0.73, blue: 0.51), description: "Auto-arrange widgets", shortcut: nil),
        FeatureItem(id: "extensions", icon: "shippingbox", label: "Extensions", color: Color(red: 0.96, green: 0.62, blue: 0.07), description: "Add new capabilities", shortcut: nil),
        FeatureItem(id: "workflows", icon: "network", label: "Workflows", color: Color(red: 0.02, green: 0.71, blue: 0.83), description: "Manage automations", shortcut: nil),
        FeatureItem(id: "inspect", icon: "scope", label: "Inspect", color: Color(red: 0.39, green: 0.40, blue: 0.95), description: "Analyze UI elements", shortcut: nil)
    ]

    // Section 3: System (3 items)
    let systemItems = [
        FeatureItem(id: "settings", icon: "gearshape", label: "Settings", color: Color(red: 0.39, green: 0.45, blue: 0.55), description: "App configuration", shortcut: "⌘,"),
        FeatureItem(id: "help", icon: "questionmark.circle", label: "Help", color: Color(red: 0.55, green: 0.36, blue: 0.96), description: "Get assistance", shortcut: "⌘/"),
        FeatureItem(id: "shortcuts", icon: "keyboard", label: "Shortcuts", color: Color(red: 0.02, green: 0.71, blue: 0.83), description: "Keyboard shortcuts", shortcut: nil)
    ]

    var body: some View {
        ZStack {
            if isOpen {
                // Backdrop
                Color.black.opacity(0.85)
                    .ignoresSafeArea()
                    .onTapGesture {
                        closeMenu()
                    }

                // Content
                ScrollView {
                    VStack(spacing: 40) {
                        // Header
                        VStack(spacing: 8) {
                            Text("Quick Launcher")
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.white)
                                .shadow(color: Color(red: 0.23, green: 0.51, blue: 0.96).opacity(0.5), radius: 20)

                            Text("Launch apps, access features, and manage settings")
                                .font(.system(size: 15))
                                .foregroundColor(.white.opacity(0.6))
                        }
                        .padding(.top, 40)
                        .opacity(opacity)
                        .offset(y: opacity == 1 ? 0 : -20)

                        // Section 1: Apps
                        if !apps.isEmpty {
                            SectionContainer(title: "Apps", delay: 0.15, isVisible: isOpen) {
                                LazyVGrid(columns: [GridItem(.adaptive(minimum: 180), spacing: 20)], spacing: 20) {
                                    ForEach(Array(apps.enumerated()), id: \.element.id) { index, app in
                                        AppButton(
                                            app: app,
                                            index: index,
                                            isHovered: hoveredId == app.id,
                                            onTap: { onLaunchApp(app) },
                                            onHover: { isHovered in
                                                hoveredId = isHovered ? app.id : nil
                                            }
                                        )
                                    }
                                }
                            }
                        }

                        // Section 2: Features
                        SectionContainer(title: "Features", delay: 0.2, isVisible: isOpen) {
                            LazyVGrid(columns: [GridItem(.adaptive(minimum: 180), spacing: 20)], spacing: 20) {
                                ForEach(Array(featureItems.enumerated()), id: \.element.id) { index, item in
                                    FeatureButton(
                                        item: item,
                                        index: index,
                                        isHovered: hoveredId == item.id,
                                        showShortcut: false,
                                        onTap: { onActionSelect(item.id) },
                                        onHover: { isHovered in
                                            hoveredId = isHovered ? item.id : nil
                                        }
                                    )
                                }
                            }
                        }

                        // Section 3: System
                        SectionContainer(title: "System", delay: 0.25, isVisible: isOpen) {
                            LazyVGrid(columns: [GridItem(.adaptive(minimum: 180), spacing: 20)], spacing: 20) {
                                ForEach(Array(systemItems.enumerated()), id: \.element.id) { index, item in
                                    FeatureButton(
                                        item: item,
                                        index: index,
                                        isHovered: hoveredId == item.id,
                                        showShortcut: true,
                                        onTap: { onActionSelect(item.id) },
                                        onHover: { isHovered in
                                            hoveredId = isHovered ? item.id : nil
                                        }
                                    )
                                }
                            }
                        }

                        // Footer hint
                        Text("Press ")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.5))
                        + Text("ESC")
                            .font(.system(size: 12, design: .monospaced))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.white.opacity(0.1))
                            .cornerRadius(6)
                            .overlay(
                                RoundedRectangle(cornerRadius: 6)
                                    .stroke(Color.white.opacity(0.2), lineWidth: 1)
                            )
                        + Text(" to close")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.5))
                    }
                    .frame(maxWidth: 1100)
                    .padding(40)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .scaleEffect(scale)
                .opacity(opacity)
            }
        }
        .onChange(of: isOpen) { newValue in
            if newValue {
                openMenu()
            } else {
                closeMenu()
            }
        }
        .onAppear {
            if isOpen {
                openMenu()
            }
        }
    }

    private func openMenu() {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            scale = 1.0
            opacity = 1.0
        }
    }

    private func closeMenu() {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            scale = 0.8
            opacity = 0.0
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            isOpen = false
        }
    }
}

// Section Container Component
struct SectionContainer<Content: View>: View {
    let title: String
    let delay: Double
    let isVisible: Bool
    @ViewBuilder let content: Content

    @State private var opacity: Double = 0
    @State private var yOffset: CGFloat = 20

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Section Header
            HStack {
                Text(title)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white.opacity(0.8))

                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [Color.white.opacity(0.1), Color.clear],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(height: 1)
            }
            .padding(.bottom, 12)

            content
        }
        .opacity(opacity)
        .offset(y: yOffset)
        .onAppear {
            if isVisible {
                withAnimation(.easeOut(duration: 0.4).delay(delay)) {
                    opacity = 1
                    yOffset = 0
                }
            }
        }
    }
}

// App Button Component
struct AppButton: View {
    let app: AppItem
    let index: Int
    let isHovered: Bool
    let onTap: () -> Void
    let onHover: (Bool) -> Void

    @State private var scale: CGFloat = 0
    @State private var opacity: Double = 0

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 10) {
                Text(app.icon)
                    .font(.system(size: 40))

                Text(app.name)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                    .lineLimit(1)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 24)
            .padding(.horizontal, 16)
            .background(
                isHovered
                    ? LinearGradient(
                        colors: [Color(red: 0.23, green: 0.51, blue: 0.96).opacity(0.2), Color(red: 0.23, green: 0.51, blue: 0.96).opacity(0.3)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    : LinearGradient(
                        colors: [Color.white.opacity(0.05), Color.white.opacity(0.08)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(
                        isHovered ? Color(red: 0.23, green: 0.51, blue: 0.96).opacity(0.5) : Color.white.opacity(0.15),
                        lineWidth: 1.5
                    )
            )
            .cornerRadius(20)
            .shadow(
                color: isHovered ? Color(red: 0.23, green: 0.51, blue: 0.96).opacity(0.3) : Color.black.opacity(0.2),
                radius: isHovered ? 12 : 4,
                y: isHovered ? 12 : 4
            )
            .scaleEffect(isHovered ? 1.05 : 1.0)
            .offset(y: isHovered ? -4 : 0)
        }
        .buttonStyle(.plain)
        .onHover { isHovered in
            withAnimation(.easeInOut(duration: 0.3)) {
                onHover(isHovered)
            }
        }
        .scaleEffect(scale)
        .opacity(opacity)
        .onAppear {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.6).delay(Double(index) * 0.04)) {
                scale = 1
                opacity = 1
            }
        }
    }
}

// Feature Button Component
struct FeatureButton: View {
    let item: FeatureItem
    let index: Int
    let isHovered: Bool
    let showShortcut: Bool
    let onTap: () -> Void
    let onHover: (Bool) -> Void

    @State private var scale: CGFloat = 0
    @State private var opacity: Double = 0

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 12) {
                // Icon container
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [item.color, item.color.opacity(0.8)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 64, height: 64)
                        .shadow(color: item.color.opacity(0.4), radius: 8)

                    Image(systemName: item.icon)
                        .font(.system(size: 28))
                        .foregroundColor(.white)
                }

                // Label and description
                VStack(spacing: 4) {
                    Text(item.label)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)

                    Text(item.description)
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.6))
                        .lineLimit(2)
                        .multilineTextAlignment(.center)

                    if showShortcut, let shortcut = item.shortcut {
                        Text(shortcut)
                            .font(.system(size: 11, design: .monospaced))
                            .foregroundColor(.white.opacity(0.5))
                            .padding(.top, 4)
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 32)
            .padding(.horizontal, 20)
            .background(
                LinearGradient(
                    colors: [item.color.opacity(0.15), item.color.opacity(0.25)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(isHovered ? item.color : item.color.opacity(0.4), lineWidth: 1.5)
            )
            .cornerRadius(24)
            .shadow(
                color: isHovered ? item.color.opacity(0.4) : Color.black.opacity(0.2),
                radius: isHovered ? 12 : 4,
                y: isHovered ? 12 : 4
            )
            .scaleEffect(isHovered ? 1.05 : 1.0)
            .offset(y: isHovered ? -4 : 0)
            .overlay(
                // Background glow on hover
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        RadialGradient(
                            colors: [item.color.opacity(isHovered ? 0.2 : 0), Color.clear],
                            center: .center,
                            startRadius: 0,
                            endRadius: 100
                        )
                    )
            )
        }
        .buttonStyle(.plain)
        .onHover { isHovered in
            withAnimation(.easeInOut(duration: 0.3)) {
                onHover(isHovered)
            }
        }
        .scaleEffect(scale)
        .opacity(opacity)
        .onAppear {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.6).delay(Double(index) * 0.05)) {
                scale = 1
                opacity = 1
            }
        }
    }
}

// Preview
struct LaunchpadMenu_Previews: PreviewProvider {
    static var previews: some View {
        LaunchpadMenu(
            isOpen: .constant(true),
            apps: [
                AppItem(id: "chrome", icon: "🌐", name: "Chrome"),
                AppItem(id: "slack", icon: "💬", name: "Slack"),
                AppItem(id: "vscode", icon: "💻", name: "VSCode")
            ],
            onActionSelect: { action in print("Selected: \(action)") },
            onLaunchApp: { app in print("Launch: \(app.name)") }
        )
        .frame(width: 1200, height: 800)
    }
}
