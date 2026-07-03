import SwiftUI

struct CheckoutView: View {
    @EnvironmentObject private var router: AppRouter
    @EnvironmentObject private var vm: ShopViewModel

    @State private var fullName = ""
    @State private var mobile = ""
    @State private var house = ""
    @State private var city = ""
    @State private var state = ""
    @State private var pincode = ""
    @State private var paymentMethod = "card"

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Order total card
                SurfaceCard {
                    HStack {
                        HStack(spacing: 16) {
                            Image(systemName: "pills.fill").font(.system(size: 26))
                                .foregroundStyle(MD.onPrimaryContainer)
                                .frame(width: 56, height: 56).background(MD.primaryContainer, in: Circle())
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Order Total").font(.title3).fontWeight(.semibold).foregroundStyle(MD.onSurface)
                                Text("\(vm.cartItemCount) Items").font(.subheadline).foregroundStyle(MD.onSurfaceVariant)
                            }
                        }
                        Spacer()
                        VStack(alignment: .trailing, spacing: 2) {
                            Text(money(vm.total)).font(.title3).fontWeight(.bold).foregroundStyle(MD.primary)
                            Text("View Details").font(.caption).underline().foregroundStyle(MD.secondary)
                        }
                    }
                    .padding(24)
                }
                .padding(.top, 16)

                // Delivery address
                sectionHeader(icon: "shippingbox.fill", title: "Delivery Address")
                SurfaceCard {
                    VStack(spacing: 16) {
                        field("Full Name", text: $fullName, id: "checkout_name_input")
                        field("Mobile Number", text: $mobile, id: "checkout_mobile_input", keyboard: .phonePad)
                        field("House No., Building, Street, Area", text: $house, id: "checkout_house_input")
                        HStack(spacing: 16) {
                            field("City", text: $city, id: "checkout_city_input")
                            field("State", text: $state, id: "checkout_state_input")
                        }
                        field("Pincode", text: $pincode, id: "checkout_pincode_input")
                    }
                    .padding(24)
                }

                // Payment method
                sectionHeader(icon: "banknote.fill", title: "Payment Method")
                SurfaceCard {
                    VStack(spacing: 12) {
                        PaymentOption(selected: paymentMethod == "card", icon: "creditcard.fill",
                                      title: "Credit / Debit Card", subtitle: "Secure gateway") { paymentMethod = "card" }
                        PaymentOption(selected: paymentMethod == "upi", icon: "qrcode.viewfinder",
                                      title: "UPI App", subtitle: "Google Pay, PhonePe, Paytm") { paymentMethod = "upi" }
                        PaymentOption(selected: paymentMethod == "cod", icon: "banknote.fill",
                                      title: "Cash on Delivery", subtitle: "Pay when you receive") { paymentMethod = "cod" }
                    }
                    .padding(24)
                }
                .padding(.bottom, 8)
            }
            .padding(.horizontal, 16)
        }
        .background(MD.background)
        .navigationTitle("Checkout")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Image(systemName: "lock.fill").foregroundStyle(MD.primary.opacity(0.5))
            }
        }
        .safeAreaInset(edge: .bottom) { bottomBar }
    }

    private var bottomBar: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Total Amount").font(.subheadline).foregroundStyle(MD.onSurfaceVariant)
                Text(money(vm.total)).font(.title2).fontWeight(.bold).foregroundStyle(MD.primary)
            }
            Spacer()
            Button {
                vm.clearCart()
                router.cartPath.append(.orderConfirmation)
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: "checkmark.circle.fill")
                    Text("Place Order").fontWeight(.semibold)
                }
                .frame(width: 180, height: 56)
                .background(MD.primary, in: Capsule())
                .foregroundStyle(MD.onPrimary)
            }
            .accessibilityIdentifier("checkout_place_order_button")
        }
        .padding(24)
        .background(MD.background)
        .overlay(Rectangle().fill(MD.outlineVariant.opacity(0.5)).frame(height: 1), alignment: .top)
    }

    private func sectionHeader(icon: String, title: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon).foregroundStyle(MD.primary)
                .frame(width: 40, height: 40).background(MD.surfaceVariant, in: Circle())
            Text(title).font(.title3).fontWeight(.semibold).foregroundStyle(MD.onSurface)
        }
    }

    private func field(_ label: String, text: Binding<String>, id: String,
                       keyboard: UIKeyboardType = .default) -> some View {
        TextField(label, text: text)
            .keyboardType(keyboard)
            .padding(.horizontal, 16).padding(.vertical, 14)
            .overlay(RoundedRectangle(cornerRadius: Radius.sm, style: .continuous).stroke(MD.outlineVariant, lineWidth: 1))
            .accessibilityIdentifier(id)
    }
}

struct PaymentOption: View {
    let selected: Bool
    let icon: String
    let title: String
    let subtitle: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: selected ? "largecircle.fill.circle" : "circle")
                    .foregroundStyle(selected ? MD.primary : MD.outline)
                Image(systemName: icon).foregroundStyle(selected ? MD.primary : MD.onSurfaceVariant)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title).font(.body).fontWeight(selected ? .semibold : .medium)
                        .foregroundStyle(selected ? MD.primary : MD.onSurface)
                    Text(subtitle).font(.subheadline).foregroundStyle(MD.onSurfaceVariant)
                }
                Spacer()
            }
            .padding(20)
            .background(selected ? MD.primaryContainer.opacity(0.5) : MD.surface,
                        in: RoundedRectangle(cornerRadius: Radius.sm, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Radius.sm, style: .continuous)
                    .stroke(selected ? MD.primary : MD.outlineVariant, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}
