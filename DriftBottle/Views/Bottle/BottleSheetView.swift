import SwiftUI

enum BottleAction {
    case keep, relay
}

struct BottleSheetView: View {
    let bottle: Bottle
    let onAction: (BottleAction) -> Void

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {
            Capsule()
                .fill(.tertiary)
                .frame(width: 36, height: 4)
                .padding(.top, 12)
                .padding(.bottom, 24)

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text(bottle.text)
                        .font(.body)
                        .lineSpacing(6)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    Text("已被 \(bottle.passedCount) 个人传递")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 24)
            }

            Divider()
                .padding(.top, 20)

            HStack(spacing: 12) {
                Button {
                    onAction(.keep)
                    dismiss()
                } label: {
                    Label("保留进收藏", systemImage: "bookmark")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)

                Button {
                    onAction(.relay)
                    dismiss()
                } label: {
                    Text("+1 接力，让它去找下一个人")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(Color(red: 0.2, green: 0.5, blue: 0.8))
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 20)
        }
        .presentationDetents([.medium, .large])
    }
}
