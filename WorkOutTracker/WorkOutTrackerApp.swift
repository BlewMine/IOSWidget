import SwiftUI

@main
struct WorkOutTrackerApp: App {
    @StateObject var store = TaskStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}