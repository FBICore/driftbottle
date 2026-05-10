import SwiftUI
import SwiftData

@main
struct DriftBottleApp: App {
    var body: some Scene {
        WindowGroup {
            OceanView()
        }
        .modelContainer(for: Bottle.self)
    }
}
