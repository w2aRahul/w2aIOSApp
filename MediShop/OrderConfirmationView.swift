import SwiftUI

struct OrderConfirmationView: View {
    @EnvironmentObject private var router: AppRouter

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Circle().fill(MD.primaryContainer).frame(width: 120, height: 120)
                Circle().fill(MD.primary).frame(width: 88, height: 88)
                Image(systemName: "checkmark").font(.system(size: 44, weight: .bold))
                    .foregroundStyle(MD.onPrimary)
            }
            .padding(.bottom, 32)

            Text("Order Confirmed").font(.title).fontWeight(.bold).foregroundStyle(MD.primary)
            Text("Your prescription order has been securely received and is being processed by our pharmacy team.")
                .font(.body).multilineTextAlignment(.center).foregroundStyle(MD.onSurfaceVariant)
                .frame(width: 320).padding(.top, 12)

            SurfaceCard {
                VStack(spacing: 0) {
                    HStack {
                        Label("Order ID", systemImage: "doc.text.fill")
                            .font(.subheadline).foregroundStyle(MD.onSurfaceVariant).labelStyle(.titleAndIcon)
                        Spacer()
                        Text("#RX-8492-MED").font(.headline).fontWeight(.semibold).foregroundStyle(MD.onSurface)
                    }
                    .padding(.bottom, 16)
                    Divider().overlay(MD.outlineVariant)
                    HStack {
                        Label("Total Amount", systemImage: "banknote.fill")
                            .font(.subheadline).foregroundStyle(MD.onSurfaceVariant).labelStyle(.titleAndIcon)
                        Spacer()
                        Text("$142.50").font(.headline).fontWeight(.bold).foregroundStyle(MD.primary)
                    }
                    .padding(.top, 16)
                }
                .padding(24)
            }
            .padding(.top, 40)

            Button {
                router.goToOrders()
            } label: {
                PrimaryButtonLabel(title: "Track Order Status", systemImage: "clock.arrow.circlepath")
            }
            .padding(.top, 40)

            Button {
                router.returnHome()
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "bag.fill")
                    Text("Return to Pharmacy").fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity).frame(height: 56)
                .overlay(Capsule().stroke(MD.outlineVariant, lineWidth: 1))
                .foregroundStyle(MD.onSurface)
            }
            .padding(.top, 16)
        }
        .padding(.horizontal, 24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(MD.background)
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
    }
}
