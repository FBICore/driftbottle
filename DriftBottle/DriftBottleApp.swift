import SwiftUI
import SwiftData

@main
struct DriftBottleApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                OceanView()
            }
        }
        .modelContainer(for: [Bottle.self, BottleEntry.self])
    }
}
