import Foundation
import SwiftData

@Model
final class Bottle {
    var id: String
    var text: String
    var passedCount: Int
    var pickedAt: Date
    var isInCollection: Bool
    var anonymousAuthorID: String

    init(id: String = UUID().uuidString,
         text: String,
         passedCount: Int = 0,
         pickedAt: Date = .now,
         isInCollection: Bool = false,
         anonymousAuthorID: String = Bottle.newAnonymousAuthorID()) {
        self.id = id
        self.text = text
        self.passedCount = passedCount
        self.pickedAt = pickedAt
        self.isInCollection = isInCollection
        self.anonymousAuthorID = anonymousAuthorID
    }

    /// Generates a new anonymous author identifier of the form `traveler_` + 8 lowercase hex chars.
    static func newAnonymousAuthorID() -> String {
        "traveler_" + String(format: "%08x", UInt32.random(in: UInt32.min...UInt32.max))
    }
}
