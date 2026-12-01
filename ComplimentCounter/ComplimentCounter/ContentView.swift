import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: ComplimentStore
    @State private var tab: Int = 0

    var body: some View {
        ZStack {
            // Global Frutiger Aero sky gradient background
            AeroBackground()
                .ignoresSafeArea()

            TabView(selection: $tab) {
                HomeView()
                    .tag(0)
                    .tabItem {
                        Label("Today", systemImage: "heart.fill")
                    }

                LogView()
                    .tag(1)
                    .tabItem {
                        Label("Logbook", systemImage: "book.fill")
                    }

                GoalView()
                    .tag(2)
                    .tabItem {
                        Label("Goal", systemImage: "star.fill")
                    }
            }
            .accentColor(Color(red: 0.2, green: 0.6, blue: 1.0))
        }
    }
}

// MARK: - Frutiger Aero Background

struct AeroBackground: View {
    var body: some View {
        LinearGradient(
            colors: [
                Color(red: 0.53, green: 0.81, blue: 0.98),
                Color(red: 0.18, green: 0.55, blue: 0.9),
                Color(red: 0.08, green: 0.35, blue: 0.75)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .overlay(
            // Subtle cloud wisp layer
            ZStack {
                Ellipse()
                    .fill(Color.white.opacity(0.12))
                    .frame(width: 300, height: 100)
                    .blur(radius: 30)
                    .offset(x: -60, y: -200)

                Ellipse()
                    .fill(Color.white.opacity(0.08))
                    .frame(width: 220, height: 70)
                    .blur(radius: 20)
                    .offset(x: 80, y: -280)
            }
        )
    }
}
