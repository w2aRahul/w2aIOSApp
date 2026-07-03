import SwiftUI

struct HydrationView: View {
    @State private var waterIntake = 2
    private let dailyGoal = 8

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Circle().fill(MD.primaryContainer.opacity(0.3)).frame(width: 160, height: 160)
                Circle()
                    .trim(from: 0, to: CGFloat(waterIntake) / CGFloat(dailyGoal))
                    .stroke(MD.primary, style: StrokeStyle(lineWidth: 12, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .frame(width: 160, height: 160)
                    .animation(.easeInOut, value: waterIntake)
                VStack(spacing: 4) {
                    Image(systemName: "drop.fill").font(.system(size: 44)).foregroundStyle(MD.primary)
                    Text("\(waterIntake) / \(dailyGoal)").font(.title3).fontWeight(.bold).foregroundStyle(MD.primary)
                    Text("Glasses").font(.subheadline).foregroundStyle(MD.onSurfaceVariant)
                }
            }
            .padding(.top, 32)

            Text("Daily Hydration Goal").font(.headline).fontWeight(.semibold)
                .foregroundStyle(MD.onSurface).padding(.top, 48)
            Text("Drinking enough water every day represents an important step in maintaining your health and well-being. Adjust your daily goal based on your needs.")
                .font(.subheadline).multilineTextAlignment(.center)
                .foregroundStyle(MD.onSurfaceVariant).padding(.top, 16)

            HStack(spacing: 32) {
                Button { if waterIntake > 0 { waterIntake -= 1 } } label: {
                    Image(systemName: "minus").foregroundStyle(MD.onSurfaceVariant)
                        .frame(width: 56, height: 56).background(MD.surfaceVariant, in: Circle())
                }
                Button { if waterIntake < dailyGoal { waterIntake += 1 } } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "plus")
                        Text("Add Glass").fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity).frame(height: 56)
                    .background(MD.primary, in: Capsule()).foregroundStyle(MD.onPrimary)
                }
            }
            .padding(.top, 32)

            Spacer()
        }
        .padding(.horizontal, 24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(MD.background)
        .navigationTitle("Hydration Limits")
        .navigationBarTitleDisplayMode(.inline)
    }
}
