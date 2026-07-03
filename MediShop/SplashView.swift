import SwiftUI

struct SplashView: View {
    @EnvironmentObject private var session: SessionState
    @State private var pulse = false

    var body: some View {
        ZStack {
            MD.surface.ignoresSafeArea()

            VStack(spacing: 24) {
                RoundedRectangle(cornerRadius: Radius.xl, style: .continuous)
                    .fill(MD.primaryContainer.opacity(pulse ? 1.0 : 0.5))
                    .frame(width: 112, height: 112)
                    .overlay(
                        Image(systemName: "cross.case.fill")
                            .font(.system(size: 52))
                            .foregroundStyle(MD.onPrimaryContainer)
                    )
                    .animation(.easeInOut(duration: 1).repeatForever(autoreverses: true), value: pulse)

                VStack(spacing: 2) {
                    Text("MediShop")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundStyle(MD.primary)
                    Text("by Way2Automation")
                        .font(.title3)
                        .foregroundStyle(MD.outline)
                }
            }

            VStack(spacing: 16) {
                Spacer()
                ProgressView()
                    .controlSize(.large)
                    .tint(MD.primary)
                Text("INITIALIZING SYSTEM")
                    .font(.caption2)
                    .tracking(2)
                    .foregroundStyle(MD.onSurfaceVariant)
            }
            .padding(.bottom, 32)
        }
        .onAppear {
            pulse = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                withAnimation { session.phase = .auth }
            }
        }
    }
}
