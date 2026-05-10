import SwiftUI

struct BottleDetailView: View {
    let text: String
    let passedCount: Int
    let onKeep: () -> Void
    let onRelay: () -> Void

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {
            header
            Divider()
            content
            Divider()
            actions
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }

    private var header: some View {
        VStack(spacing: 6) {
            Image(systemName: "bubbles.and.sparkles.fill")
                .font(.system(size: 36))
                .foregroundStyle(.blue.opacity(0.7))
                .padding(.top, 28)

            Text(passedCount > 0
                 ? "这个瓶子已经传递了 \(passedCount) 次"
                 : "刚刚漂来的瓶子")
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.bottom, 20)
        }
    }

    private var content: some View {
        ScrollView {
            Text(text)
                .font(.body)
                .lineSpacing(7)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(28)
        }
    }

    private var actions: some View {
        HStack(spacing: 12) {
            actionButton(
                icon: "arrow.up.forward.circle.fill",
                label: "+1 接力",
                sublabel: "让它去找下一个人",
                color: .blue
            ) {
                onRelay()
                dismiss()
            }

            actionButton(
                icon: "heart.fill",
                label: "保留",
                sublabel: "进入收藏",
                color: .pink
            ) {
                onKeep()
                dismiss()
            }
        }
        .padding(16)
    }

    private func actionButton(
        icon: String,
        label: String,
        sublabel: String,
        color: Color,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.title2)
                Text(label)
                    .font(.caption.weight(.semibold))
                Text(sublabel)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .background(color.opacity(0.08), in: RoundedRectangle(cornerRadius: 16))
        }
        .foregroundStyle(color)
    }
}
