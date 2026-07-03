import SwiftUI

struct CartView: View {
    @EnvironmentObject private var router: AppRouter
    @EnvironmentObject private var vm: ShopViewModel

    var body: some View {
        Group {
            if vm.cartItems.isEmpty {
                VStack {
                    Text("Your cart is empty.").font(.title3).foregroundStyle(MD.onSurface)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(vm.cartItems) { item in
                            CartItemRow(
                                item: item,
                                onIncrease: { vm.updateCartItemQuantity(productId: item.product.id, quantity: item.quantity + 1) },
                                onDecrease: { vm.updateCartItemQuantity(productId: item.product.id, quantity: item.quantity - 1) },
                                onRemove: { vm.removeCartItem(productId: item.product.id) }
                            )
                        }
                        orderSummary
                    }
                    .padding(.horizontal, 16).padding(.top, 8)
                }
            }
        }
        .background(MD.background)
        .navigationTitle("Your Cart")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var orderSummary: some View {
        SurfaceCard {
            VStack(alignment: .leading, spacing: 0) {
                Text("Order Summary").font(.title3).fontWeight(.semibold).foregroundStyle(MD.onSurface)

                HStack {
                    TextField("Promo code", text: .constant(""))
                        .padding(.horizontal, 16).frame(height: 52)
                        .overlay(Capsule().stroke(MD.outlineVariant, lineWidth: 1))
                    Button { } label: {
                        Text("Apply").padding(.horizontal, 20).frame(height: 52)
                            .background(MD.primaryContainer, in: Capsule())
                            .foregroundStyle(MD.onPrimaryContainer)
                    }
                }
                .padding(.top, 16).padding(.bottom, 4)

                Divider().overlay(MD.outlineVariant).padding(.vertical, 12)

                summaryRow("Subtotal", money(vm.subtotal))
                summaryRow("Shipping", "Calculated at checkout")
                summaryRow("Tax", money(vm.tax))

                Divider().overlay(MD.outlineVariant).padding(.vertical, 12)

                HStack {
                    Text("Total").font(.title3).fontWeight(.semibold).foregroundStyle(MD.onSurface)
                    Spacer()
                    Text(money(vm.total)).font(.title).fontWeight(.bold).foregroundStyle(MD.primary)
                }

                Button {
                    router.cartPath.append(.checkout)
                } label: {
                    PrimaryButtonLabel(title: "Secure Checkout", systemImage: "lock.fill")
                }
                .accessibilityIdentifier("cart_checkout_button")
                .padding(.top, 24)
            }
            .padding(24)
        }
        .padding(.vertical, 16)
    }

    private func summaryRow(_ label: String, _ value: String) -> some View {
        HStack {
            Text(label).font(.subheadline).foregroundStyle(MD.onSurfaceVariant)
            Spacer()
            Text(value).font(.subheadline).foregroundStyle(MD.onSurfaceVariant)
        }
        .padding(.vertical, 4)
    }
}

struct CartItemRow: View {
    let item: CartItem
    let onIncrease: () -> Void
    let onDecrease: () -> Void
    let onRemove: () -> Void

    var body: some View {
        SurfaceCard {
            HStack(spacing: 16) {
                ProductImage(url: item.product.imageURL, padding: 12, contentMode: .fit)
                    .frame(width: 80, height: 80)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))

                VStack(alignment: .leading, spacing: 0) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(item.product.name).font(.subheadline).fontWeight(.semibold)
                                .foregroundStyle(MD.onSurface).lineLimit(1)
                            Text(item.product.formFactor.isEmpty ? "Count - Various" : item.product.formFactor)
                                .font(.caption).foregroundStyle(MD.onSurfaceVariant)
                        }
                        Spacer()
                        Text(money(item.product.price)).font(.subheadline).fontWeight(.semibold)
                            .foregroundStyle(MD.onSurface)
                    }
                    .padding(.bottom, 16)

                    HStack {
                        HStack(spacing: 8) {
                            Button(action: onDecrease) {
                                Image(systemName: "minus").font(.system(size: 15)).frame(width: 32, height: 32)
                            }
                            Text("\(item.quantity)").font(.headline).foregroundStyle(MD.onSurface)
                            Button(action: onIncrease) {
                                Image(systemName: "plus").font(.system(size: 15)).frame(width: 32, height: 32)
                                    .background(MD.surface, in: Circle())
                            }
                        }
                        .padding(4)
                        .background(MD.surfaceVariant.opacity(0.5), in: Capsule())
                        .foregroundStyle(MD.onSurface)
                        Spacer()
                        Button(action: onRemove) {
                            Image(systemName: "trash").foregroundStyle(MD.error)
                        }
                    }
                }
            }
            .padding(16)
        }
    }
}
