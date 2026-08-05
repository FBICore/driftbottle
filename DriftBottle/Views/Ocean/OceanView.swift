import SwiftUI
import SwiftData

struct OceanView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = OceanViewModel()
    @State private var isShowingBottle = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.04, green: 0.22, blue: 0.50),
                    Color(red: 0.10, green: 0.42, blue: 0.72)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()
                Image(systemName: "water.waves")
                    .font(.system(size: 72))
                    .foregroundStyle(.white.opacity(0.85))
                Spacer()
                Button {
                    guard !viewModel.isLoading else { return }
                    Task {
                        await viewModel.pickBottle()
                        if viewModel.pickedBottle != nil {
                            isShowingBottle = true
                        }
                    }
                } label: {
                    Group {
                        if viewModel.isLoading {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Text("捡一个瓶子")
                                .font(.title3.bold())
                                .foregroundStyle(.white)
                        }
                    }
                    .frame(minWidth: 160)
                    .padding(.horizontal, 44)
                    .padding(.vertical, 16)
                    .background(.ultraThinMaterial, in: Capsule())
                }
                Spacer()
            }

            if viewModel.showRelayedToast {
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
        .animation(.easeInOut(duration: 0.3), value: viewModel.showRelayedToast)
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.hidden, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink {
                    CollectionView()
                } label: {
                    Image(systemName: "bookmark")
                        .foregroundStyle(.white)
                }
            }
        }
        .sheet(isPresented: $isShowingBottle) {
            if let bottle = viewModel.pickedBottle {
                BottleSheetView(bottle: bottle) { action in
                    switch action {
                    case .keep:
                        viewModel.keep(bottle, in: modelContext)
                    case .relay:
                        Task { await viewModel.relay(bottle) }
                    }
                }
            }
        }
    }
}
