# How to Run the Swift Version

## Option 1: Quick Preview with Swift Playgrounds (Easiest)

1. Open Xcode
2. File → New → Playground
3. Choose "macOS" platform
4. Copy the contents of `HorizontalBar.swift` or `LaunchpadMenu.swift` into the playground
5. Click the Play button to see live preview

## Option 2: Create a Full macOS App

### Using Xcode:
1. Open Xcode
2. File → New → Project
3. Choose "macOS" → "App"
4. Name it "CursorHalo-Swift"
5. Choose SwiftUI interface
6. Save to Desktop

7. Replace ContentView.swift with this code:

```swift
import SwiftUI

struct ContentView: View {
    @State private var showLaunchpad = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack {
                Spacer()

                // HorizontalBar at bottom
                HorizontalBar(
                    onOpenControlCenter: { print("Open Control Center") },
                    onOpenStudio: { print("Open Studio") },
                    onSearch: { showLaunchpad = true }
                )
                .padding(.bottom, 20)
            }

            // LaunchpadMenu overlay
            if showLaunchpad {
                LaunchpadMenu(
                    isOpen: $showLaunchpad,
                    apps: [
                        AppItem(id: "chrome", icon: "🌐", name: "Chrome"),
                        AppItem(id: "slack", icon: "💬", name: "Slack"),
                        AppItem(id: "vscode", icon: "💻", name: "VSCode")
                    ],
                    onActionSelect: { action in
                        print("Selected: \(action)")
                        showLaunchpad = false
                    },
                    onLaunchApp: { app in
                        print("Launch: \(app.name)")
                        showLaunchpad = false
                    }
                )
            }
        }
        .frame(minWidth: 800, minHeight: 600)
    }
}
```

8. Add `HorizontalBar.swift` and `LaunchpadMenu.swift` to the project:
   - Right-click on project in sidebar
   - "Add Files to Project"
   - Select both .swift files

9. Click ▶ Run button

## Option 3: Command Line (No Xcode GUI)

```bash
cd ~/Desktop/CursorHalo-Swift

# Create a simple main.swift to run it
cat > main.swift << 'EOF'
import SwiftUI

@main
struct CursorHaloApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
EOF

# Compile and run
swiftc -o CursorHalo main.swift HorizontalBar.swift LaunchpadMenu.swift -framework SwiftUI -framework AppKit
./CursorHalo
```

## What You'll See

- Bottom horizontal bar with blur effect
- Category pills you can click
- Studio button with purple gradient
- Click Search to open the Launchpad menu
- Full 3-section launcher with animations
