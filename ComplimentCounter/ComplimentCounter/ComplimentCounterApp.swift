import SwiftUI

@main
struct ComplimentCounterApp: App {
    @StateObject private var store = ComplimentStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
