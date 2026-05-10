import Foundation
import SwiftData

@Model
final class Bottle {
    var id: String
    var text: String
    var passedCount: Int
    var pickedAt: Date
    var isKept: Bool

    init(id: String = UUID().uuidString, text: String, passedCount: Int, pickedAt: Date = .now, isKept: Bool = false) {
        self.id = id
        self.text = text
        self.passedCount = passedCount
        self.pickedAt = pickedAt
        self.isKept = isKept
    }
}

struct MockBottle {
    let text: String
    let passedCount: Int
}

extension MockBottle {
    static let pool: [MockBottle] = [
        MockBottle(
            text: "今天是我离开北京的第 3 天。还没习惯一个人吃饭。如果你看到这个瓶子，希望你今天不是一个人。",
            passedCount: 12
        ),
        MockBottle(
            text: "刚体检完。医生说没事，但我哭了一路回家。原来活着这么贵。",
            passedCount: 47
        ),
        MockBottle(
            text: "我妈今天问我「你最近过得开心吗」。我说开心。我们都知道我在撒谎。但有些谎言是温柔的。",
            passedCount: 89
        ),
        MockBottle(
            text: "凌晨 4 点。我刚 push 了我人生第一个 PR，被 merge 了。没人知道我是谁，但我知道这个 commit 会一直在那里。",
            passedCount: 3
        ),
        MockBottle(
            text: "如果你也曾经在地铁上突然想哭却没哭出来——我懂。你不是矫情。你只是太久没人问你「你还好吗」。",
            passedCount: 156
        ),
    ]
}
