import SwiftUI
import SwiftData

struct FavoritesView: View {
    @Environment(\.dismiss) private var dismiss
    @Query(
        filter: #Predicate<Bottle> { $0.isKept },
        sort: \Bottle.pickedAt,
        order: .reverse
    ) private var bottles: [Bottle]

    var body: some View {
        NavigationStack {
            Group {
                if bottles.isEmpty {
                    emptyState
                } else {
                    list
                }
            }
            .navigationTitle("收藏夹")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("完成") { dismiss() }
                }
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "heart")
                .font(.system(size: 48))
                .foregroundStyle(.secondary)
            Text("还没有收藏")
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var list: some View {
        List(bottles) { bottle in
            VStack(alignment: .leading, spacing: 6) {
                Text(bottle.text)
                    .font(.body)
                    .lineLimit(3)
                HStack {
                    Text("传递了 \(bottle.passedCount) 次")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text(bottle.pickedAt.formatted(date: .abbreviated, time: .omitted))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.vertical, 4)
        }
    }
}

#Preview {
    FavoritesView()
        .modelContainer(for: Bottle.self, inMemory: true)
}
