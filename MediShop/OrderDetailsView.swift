import SwiftUI

struct OrderDetailsView: View {
    @Environment(\.dismiss) private var dismiss
    let orderId: String

    private var order: Order { sampleOrders.first { $0.id == orderId } ?? sampleOrders[0] }

    var body: some View {
        VStack(spacing: 16) {
            SurfaceCard {
                VStack(alignment: .leading, spacing: 0) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Order #\(order.id)").font(.caption).foregroundStyle(MD.onSurfaceVariant)
                            Text(order.date).font(.headline).fontWeight(.semibold).foregroundStyle(MD.onSurface)
                        }
                        Spacer()
                        StatusBadge(status: order.status)
                    }

                    Text("Items").font(.headline).fontWeight(.semibold)
                        .foregroundStyle(MD.onSurface).padding(.top, 24)
                    Text(order.itemsDesc).font(.body).foregroundStyle(MD.onSurfaceVariant).padding(.top, 8)

                    Divider().overlay(MD.outlineVariant).padding(.vertical, 16)

                    HStack {
                        Text("Total Amount").font(.headline).foregroundStyle(MD.onSurface)
                        Spacer()
                        Text(money(order.total)).font(.title3).fontWeight(.bold).foregroundStyle(MD.primary)
                    }
                }
                .padding(20)
            }
            .padding(.top, 16)

            Button { dismiss() } label: {
                PrimaryButtonLabel(title: "Back to Orders")
            }
            Spacer()
        }
        .padding(.horizontal, 16)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(MD.background)
        .navigationTitle("Order Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
