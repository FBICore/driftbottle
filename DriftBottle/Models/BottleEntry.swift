import Foundation
import SwiftData

/// One link in a relay chain. Each `Bottle` may have multiple `BottleEntry` records,
/// one per person who continues the story.
@Model
final class BottleEntry {
    var id: String
    var text: String
    var anonymousAuthorID: String
    var createdAt: Date

    init(id: String = UUID().uuidString,
         text: String,
         anonymousAuthorID: String = Bottle.newAnonymousAuthorID(),
         createdAt: Date = .now) {
        self.id = id
        self.text = text
        self.anonymousAuthorID = anonymousAuthorID
        self.createdAt = createdAt
    }
}
