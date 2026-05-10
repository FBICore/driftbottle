import Observation

@Observable
final class OceanViewModel {
    var currentBottle: (id: String, text: String, passedCount: Int)? = nil
    var isLoading = false

    func pickBottle() async {
        guard !isLoading else { return }
        isLoading = true
        defer { isLoading = false }

        if let resp = try? await NetworkClient.shared.randomBottle() {
            currentBottle = (id: resp.id, text: resp.text, passedCount: resp.passedCount)
            return
        }
        // fallback to mock when backend is unreachable
        let mock = MockBottle.pool.randomElement()!
        currentBottle = (id: UUID().uuidString, text: mock.text, passedCount: mock.passedCount)
    }

    func relay() async {
        guard let bottle = currentBottle else { return }
        _ = try? await NetworkClient.shared.relay(id: bottle.id)
        currentBottle = nil
    }

    func clearBottle() {
        currentBottle = nil
    }
}
