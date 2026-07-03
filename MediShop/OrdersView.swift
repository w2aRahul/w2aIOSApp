import SwiftUI

struct OrderStatusStyle {
    let text: String
    let icon: String
    let color: Color
    let background: Color
}

func statusStyle(_ status: OrderStatus) -> OrderStatusStyle {
    switch status {
    case .delivered:
        return .init(text: "Delivered", icon: "checkmark.circle.fill",
                     color: MD.primary, background: MD.primaryContainer.opacity(0.3))
    case .pendingSignature:
        return .init(text: "Pending Signature", icon: "pencil.line",
                     color: MD.secondary, background: MD.secondaryContainer.opacity(0.3))
    case .processing:
        return .init(text: "Processing", icon: "hourglass",
                     color: MD.onSurface, background: MD.surfaceVariant)
    }
}

struct StatusBadge: View {
    let status: OrderStatus
    var body: some View {
        let s = statusStyle(status)
        HStack(spacing: 6) {
            Image(systemName: s.icon).font(.system(size: 13))
            Text(s.text).font(.caption).fontWeight(.medium)
        }
        .padding(.horizontal, 12).padding(.vertical, 6)
        .background(s.background, in: Capsule())
        .foregroundStyle(s.color)
    }
}

struct OrdersView: View {
    @EnvironmentObject private var router: AppRouter

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                HStack {
                    Text("Order History").font(.title3).fontWeight(.semibold).foregroundStyle(MD.onSurface)
                    Spacer()
                    Button { } label: {
                        Text("Filter").padding(.horizontal, 16).padding(.vertical, 8)
                            .overlay(Capsule().stroke(MD.outlineVariant, lineWidth: 1))
                            .foregroundStyle(MD.onSurface)
                    }
                }
                .padding(.top, 8)

                ForEach(sampleOrders) { order in
                    OrderCard(order: order) { router.ordersPath.append(.orderDetails(id: order.id)) }
                }
            }
            .padding(.horizontal, 16)
        }
        .background(MD.background)
        .navigationTitle("Your Orders")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { } label: { Image(systemName: "magnifyingglass").foregroundStyle(MD.onSurface) }
            }
        }
    }
}

struct OrderCard: View {
    let order: Order
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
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
                    Text(order.itemsDesc).font(.body).foregroundStyle(MD.onSurfaceVariant)
                        .lineLimit(2).padding(.top, 16)
                    Text(money(order.total)).font(.title3).fontWeight(.bold)
                        .foregroundStyle(MD.primary).padding(.top, 8)

                    Divider().overlay(MD.outlineVariant).padding(.top, 16).padding(.bottom, 12)
                    HStack {
                        Spacer()
                        Text("View Details").fontWeight(.semibold).foregroundStyle(MD.primary)
                        Image(systemName: "arrow.right").font(.system(size: 15)).foregroundStyle(MD.primary)
                    }
                }
                .padding(20)
            }
        }
        .buttonStyle(.plain)
    }
}
