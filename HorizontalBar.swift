// HorizontalBar.swift - Native macOS implementation
// Bottom horizontal bar with Hub icon, Category pills, and Search
// Similar to macOS Touch Bar or iOS bottom navigation

import SwiftUI

struct Category: Identifiable {
    let id: String
    let name: String
    let icon: String
    let folder: String
}

struct HorizontalBar: View {
    @State private var activeCategory: Category? = nil
    @State private var hoveredCategory: Category? = nil
    @State private var hoveredButton: String? = nil

    let categories = [
        Category(id: "social", name: "Social", icon: "📱", folder: "Social"),
        Category(id: "work", name: "Work", icon: "💼", folder: "Work"),
        Category(id: "creative", name: "Creative", icon: "🎨", folder: "Creative"),
        Category(id: "productivity", name: "Productivity", icon: "⚡", folder: "Productivity"),
        Category(id: "dev", name: "Dev", icon: "👨‍💻", folder: "Dev")
    ]

    var onOpenControlCenter: () -> Void
    var onOpenStudio: () -> Void
    var onSearch: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            // Hub Icon - Opens Control Center
            Button(action: onOpenControlCenter) {
                Text("⚡")
                    .font(.system(size: 20))
                    .frame(width: 44, height: 44)
                    .background(
                        LinearGradient(
                            colors: [Color(red: 0.23, green: 0.51, blue: 0.96), Color(red: 0.55, green: 0.36, blue: 0.96)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .cornerRadius(12)
                    .scaleEffect(hoveredButton == "hub" ? 1.1 : 1.0)
                    .shadow(color: hoveredButton == "hub" ? Color(red: 0.23, green: 0.51, blue: 0.96).opacity(0.4) : .clear, radius: 8, y: 8)
            }
            .buttonStyle(.plain)
            .onHover { isHovered in
                withAnimation(.easeInOut(duration: 0.2)) {
                    hoveredButton = isHovered ? "hub" : nil
                }
            }

            // Divider
            Divider()
                .frame(width: 1, height: 30)
                .background(Color.white.opacity(0.1))

            // Category Pills
            HStack(spacing: 8) {
                ForEach(categories) { category in
                    CategoryPill(
                        category: category,
                        isActive: activeCategory?.id == category.id,
                        isHovered: hoveredCategory?.id == category.id,
                        onTap: { toggleCategory(category) },
                        onHover: { isHovered in
                            withAnimation(.easeInOut(duration: 0.15)) {
                                hoveredCategory = isHovered ? category : nil
                            }
                        }
                    )
                }
            }

            // Divider
            Divider()
                .frame(width: 1, height: 30)
                .background(Color.white.opacity(0.1))

            // Studio Button
            Button(action: onOpenStudio) {
                HStack(spacing: 6) {
                    Text("🛠️")
                        .font(.system(size: 16))
                    Text("Studio")
                        .font(.system(size: 13, weight: .semibold))
                    Text("⌘⇧U")
                        .font(.system(size: 11))
                        .opacity(0.6)
                }
                .foregroundColor(.white.opacity(0.95))
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(
                    LinearGradient(
                        colors: [
                            Color(red: 0.55, green: 0.36, blue: 0.96).opacity(hoveredButton == "studio" ? 0.25 : 0.15),
                            Color(red: 0.23, green: 0.51, blue: 0.96).opacity(hoveredButton == "studio" ? 0.25 : 0.15)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color(red: 0.55, green: 0.36, blue: 0.96).opacity(hoveredButton == "studio" ? 0.5 : 0.3), lineWidth: 1)
                )
                .cornerRadius(10)
                .shadow(color: Color(red: 0.55, green: 0.36, blue: 0.96).opacity(hoveredButton == "studio" ? 0.35 : 0.2), radius: hoveredButton == "studio" ? 16 : 8, y: hoveredButton == "studio" ? 4 : 2)
                .scaleEffect(y: hoveredButton == "studio" ? 1.05 : 1.0)
            }
            .buttonStyle(.plain)
            .onHover { isHovered in
                withAnimation(.easeInOut(duration: 0.15)) {
                    hoveredButton = isHovered ? "studio" : nil
                }
            }

            // Search Button
            Button(action: onSearch) {
                HStack(spacing: 6) {
                    Text("🔍")
                        .font(.system(size: 16))
                    Text("⌘K")
                        .font(.system(size: 13, weight: .semibold))
                }
                .foregroundColor(.white.opacity(0.8))
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Color.white.opacity(hoveredButton == "search" ? 0.1 : 0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.white.opacity(hoveredButton == "search" ? 0.15 : 0.08), lineWidth: 1)
                )
                .cornerRadius(10)
            }
            .buttonStyle(.plain)
            .onHover { isHovered in
                withAnimation(.easeInOut(duration: 0.15)) {
                    hoveredButton = isHovered ? "search" : nil
                }
            }
        }
        .padding(.horizontal, 16)
        .frame(height: 60)
        .background(
            VisualEffectBlur(material: .hudWindow, blendingMode: .withinWindow)
                .overlay(Color(white: 0.12, opacity: 0.95))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.4), radius: 10, y: 10)
    }

    private func toggleCategory(_ category: Category) {
        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
            if activeCategory?.id == category.id {
                activeCategory = nil
            } else {
                activeCategory = category
            }
        }
    }
}

// Category Pill Component
struct CategoryPill: View {
    let category: Category
    let isActive: Bool
    let isHovered: Bool
    let onTap: () -> Void
    let onHover: (Bool) -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 6) {
                Text(category.icon)
                    .font(.system(size: 16))
                Text(category.name)
                    .font(.system(size: 13, weight: .semibold))
            }
            .foregroundColor(isActive ? .white : .white.opacity(0.8))
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(
                isActive
                    ? Color(red: 0.23, green: 0.51, blue: 0.96).opacity(0.2)
                    : Color.white.opacity(isHovered ? 0.1 : 0.05)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(
                        isActive
                            ? Color(red: 0.23, green: 0.51, blue: 0.96).opacity(0.4)
                            : Color.white.opacity(isHovered ? 0.15 : 0.08),
                        lineWidth: 1.5
                    )
            )
            .cornerRadius(10)
        }
        .buttonStyle(.plain)
        .onHover { isHovered in
            onHover(isHovered)
        }
    }
}

// VisualEffect blur for glass morphism
struct VisualEffectBlur: NSViewRepresentable {
    var material: NSVisualEffectView.Material
    var blendingMode: NSVisualEffectView.BlendingMode

    func makeNSView(context: Context) -> NSVisualEffectView {
        let view = NSVisualEffectView()
        view.material = material
        view.blendingMode = blendingMode
        view.state = .active
        return view
    }

    func updateNSView(_ nsView: NSVisualEffectView, context: Context) {
        nsView.material = material
        nsView.blendingMode = blendingMode
    }
}

// Preview
struct HorizontalBar_Previews: PreviewProvider {
    static var previews: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack {
                Spacer()
                HorizontalBar(
                    onOpenControlCenter: { print("Open Control Center") },
                    onOpenStudio: { print("Open Studio") },
                    onSearch: { print("Search") }
                )
                .padding(.bottom, 20)
            }
        }
        .frame(width: 800, height: 600)
    }
}
