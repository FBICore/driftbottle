import Observation

@Observable
final class OceanViewModel {
    var currentMock: MockBottle? = nil

    private var pickIndex = 0
    private let pool = MockBottle.pool

    func pickBottle() {
        currentMock = pool[pickIndex % pool.count]
        pickIndex += 1
    }

    func clearBottle() {
        currentMock = nil
    }
}
