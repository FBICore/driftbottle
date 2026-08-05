import Foundation
import SwiftData

@MainActor
@Observable
final class OceanViewModel {
    var pickedBottle: Bottle?
    var isLoading = false
    var showRelayedToast = false

    /// Fetch a bottle from the backend, falling back to a local mock on failure.
    func pickBottle() async {
        guard !isLoading else { return }
        isLoading = true
        defer { isLoading = false }

        if let resp = try? await NetworkClient.shared.randomBottle() {
            pickedBottle = Bottle(id: resp.id, text: resp.text, passedCount: resp.passedCount)
        } else {
            pickedBottle = MockBottleProvider.randomBottle()
        }
    }

    /// Keep a bottle in the private collection.
    func keep(_ bottle: Bottle, in context: ModelContext) {
        context.insert(bottle)
        bottle.isInCollection = true
        bottle.pickedAt = .now
        try? context.save()
    }

    /// Relay a bottle back into the ocean, showing a transient toast.
    func relay(_ bottle: Bottle) async {
        guard let resp = try? await NetworkClient.shared.relay(id: bottle.id) else { return }
        bottle.passedCount = resp.passedCount
        showRelayedToast = true
        Task {
            try? await Task.sleep(for: .seconds(2.5))
            showRelayedToast = false
        }
    }
}
