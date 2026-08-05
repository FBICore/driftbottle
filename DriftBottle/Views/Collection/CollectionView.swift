import SwiftUI
import SwiftData

struct CollectionView: View {
    @Query(filter: #Predicate<Bottle> { $0.isInCollection }, sort: \.pickedAt, order: .reverse)
    private var savedBottles: [Bottle]

    var body: some View {
        Group {
            if savedBottles.isEmpty {
                emptyState
            } else {
                List(savedBottles) { bottle in
                    VStack(alignment: .leading, spacing: 8) {
                        Text(bottle.text)
                            .font(.body)
                            .lineLimit(4)
                        HStack {
                            Text("已被 \(bottle.passedCount) 个人传递")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Spacer()
                            Text(bottle.pickedAt.formatted(date: .abbreviated, time: .omitted))
                                .font(.caption2)
                                .foregroundStyle(.tertiary)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .navigationTitle("我的收藏")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "bookmark")
                .font(.system(size: 56))
                .foregroundStyle(.secondary)
            Text("还没有收藏")
                .font(.title2)
                .foregroundStyle(.secondary)
            Text("捡到喜欢的瓶子就保留下来吧")
                .font(.subheadline)
                .foregroundStyle(.tertiary)
        }
    }
}
