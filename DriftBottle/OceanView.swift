import SwiftUI
import SwiftData

struct OceanView: View {
    @State private var viewModel = OceanViewModel()
    @State private var showingBottle = false
    @State private var showingFavorites = false
    @State private var showRelayedToast = false
    @Environment(\.modelContext) private var modelContext
    @Query(filter: #Predicate<Bottle> { $0.isKept }) private var keptBottles: [Bottle]

    var body: some View {
        NavigationStack {
            ZStack {
                background
                foreground
                if showRelayedToast {
                    VStack {
                        Spacer()
                        Text("瓶子已飘走 ✓")
                            .font(.subheadline)
                            .foregroundStyle(.white)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 10)
                            .background(.black.opacity(0.65), in: Capsule())
                            .padding(.bottom, 88)
                    }
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingFavorites = true
                    } label: {
                        Image(systemName: "heart.fill")
                            .foregroundStyle(.white.opacity(0.85))
                    }
                }
            }
        }
        .sheet(isPresented: $showingBottle) {
            if let bottle = viewModel.currentBottle {
                BottleDetailView(
                    text: bottle.text,
                    passedCount: bottle.passedCount,
                    onKeep: {
                        let saved = Bottle(id: bottle.id, text: bottle.text, passedCount: bottle.passedCount, isKept: true)
                        modelContext.insert(saved)
                        viewModel.clearBottle()
                    },
                    onRelay: {
                        Task { await viewModel.relay() }
                        withAnimation(.easeInOut(duration: 0.3)) { showRelayedToast = true }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                            withAnimation(.easeInOut(duration: 0.3)) { showRelayedToast = false }
                        }
                    }
                )
            }
        }
        .sheet(isPresented: $showingFavorites) {
            FavoritesView()
        }
    }

    private var background: some View {
        LinearGradient(
            colors: [
                Color(red: 0.00, green: 0.47, blue: 0.71),
                Color(red: 0.01, green: 0.24, blue: 0.54),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }

    private var foreground: some View {
        VStack(spacing: 32) {
            Spacer()

            Image(systemName: "water.waves")
                .font(.system(size: 72))
                .foregroundStyle(.white.opacity(0.85))

            VStack(spacing: 8) {
                Text("漂流瓶")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundStyle(.white)

                Text("每一瓶都是一个真实的故事")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.65))
            }

            Spacer()

            VStack(spacing: 12) {
                pickButton

                if !keptBottles.isEmpty {
                    Text("收藏夹 · \(keptBottles.count) 个")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.55))
                }
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 48)
        }
    }

    private var pickButton: some View {
        Button {
            Task {
                await viewModel.pickBottle()
                showingBottle = true
            }
        } label: {
            Group {
                if viewModel.isLoading {
                    ProgressView()
                        .tint(.white)
                } else {
                    HStack(spacing: 10) {
                        Image(systemName: "hand.raised.fill")
                        Text("捡一个瓶子")
                            .fontWeight(.semibold)
                    }
                }
            }
            .font(.title3)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .background(.white.opacity(0.18), in: RoundedRectangle(cornerRadius: 28))
            .overlay(
                RoundedRectangle(cornerRadius: 28)
                    .strokeBorder(.white.opacity(0.35), lineWidth: 1)
            )
        }
        .disabled(viewModel.isLoading)
    }
}

#Preview {
    OceanView()
        .modelContainer(for: Bottle.self, inMemory: true)
}
