import SwiftUI

struct ProductDetailView: View {
    @EnvironmentObject private var router: AppRouter
    @EnvironmentObject private var vm: ShopViewModel
    let productId: String
    @State private var quantity = 1

    private var product: Product? { sampleProducts.first { $0.id == productId } }

    var body: some View {
        if let product {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    // Hero image
                    ZStack(alignment: .bottomLeading) {
                        ProductImage(url: product.imageURL, padding: 48, contentMode: .fit)
                            .aspectRatio(1, contentMode: .fit)
                            .frame(maxWidth: .infinity)
                        HStack(spacing: 6) {
                            Image(systemName: "checkmark.seal.fill").font(.system(size: 14))
                            Text("Rx Required").font(.caption).fontWeight(.medium)
                        }
                        .padding(.horizontal, 12).padding(.vertical, 6)
                        .background(MD.surface, in: Capsule())
                        .foregroundStyle(MD.onSurfaceVariant)
                        .padding(24)
                    }

                    VStack(alignment: .leading, spacing: 0) {
                        HStack(spacing: 8) {
                            PillTag(text: product.category)
                            PillTag(text: product.formFactor.isEmpty ? "Various" : product.formFactor)
                        }
                        .padding(.bottom, 12)

                        Text(product.name).font(.title).fontWeight(.bold).foregroundStyle(MD.onSurface)

                        HStack(alignment: .bottom, spacing: 8) {
                            Text("$\(trimmed(product.price))").font(.title).fontWeight(.bold)
                                .foregroundStyle(MD.primary)
                            Text("/ \(product.formFactor)").font(.body)
                                .foregroundStyle(MD.onSurfaceVariant).padding(.bottom, 4)
                        }
                        .padding(.top, 8)

                        // Medication details card
                        SurfaceCard {
                            VStack(alignment: .leading, spacing: 16) {
                                infoHeader(icon: "info.circle.fill", title: "Medication Details")
                                Text(product.details.isEmpty ? product.description : product.details)
                                    .font(.body).foregroundStyle(MD.onSurfaceVariant)

                                if !product.dosage.isEmpty {
                                    Divider().overlay(MD.outlineVariant)
                                    infoHeader(icon: "cross.case.fill", title: "Standard Dosage")
                                    Text(product.dosage).font(.body).foregroundStyle(MD.onSurfaceVariant)
                                }
                            }
                            .padding(24)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .padding(.top, 28)

                        // Safety info card
                        if !product.safetyInfo.isEmpty {
                            SurfaceCard(background: MD.errorContainer.opacity(0.2),
                                        borderColor: MD.error.opacity(0.2)) {
                                VStack(alignment: .leading, spacing: 16) {
                                    HStack(spacing: 16) {
                                        Image(systemName: "exclamationmark.triangle.fill")
                                            .foregroundStyle(MD.error)
                                            .frame(width: 40, height: 40)
                                            .background(MD.errorContainer, in: Circle())
                                        Text("Safety Information").font(.title3).fontWeight(.semibold)
                                            .foregroundStyle(MD.error)
                                    }
                                    ForEach(product.safetyInfo, id: \.self) { info in
                                        HStack(alignment: .top, spacing: 8) {
                                            Text("•").foregroundStyle(MD.error)
                                            Text(info).font(.body).foregroundStyle(MD.onSurfaceVariant)
                                        }
                                    }
                                }
                                .padding(24)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            .padding(.top, 16)
                        }
                    }
                    .padding(24)
                }
            }
            .background(MD.background)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { } label: { Image(systemName: "heart").foregroundStyle(MD.onSurfaceVariant) }
                }
            }
            .safeAreaInset(edge: .bottom) { bottomBar(product: product) }
        } else {
            Text("Product not found").foregroundStyle(MD.onSurfaceVariant)
        }
    }

    private func infoHeader(icon: String, title: String) -> some View {
        HStack(spacing: 16) {
            Image(systemName: icon).foregroundStyle(MD.primary)
                .frame(width: 40, height: 40)
                .background(MD.surfaceVariant, in: Circle())
            Text(title).font(.title3).fontWeight(.semibold).foregroundStyle(MD.onSurface)
        }
    }

    private func bottomBar(product: Product) -> some View {
        VStack(spacing: 16) {
            HStack {
                Text("Quantity").font(.headline).foregroundStyle(MD.onSurfaceVariant)
                Spacer()
                HStack(spacing: 0) {
                    Button { if quantity > 1 { quantity -= 1 } } label: {
                        Image(systemName: "minus").foregroundStyle(MD.onSurfaceVariant).frame(width: 36, height: 36)
                    }
                    Text("\(quantity)").font(.headline).fontWeight(.semibold)
                        .foregroundStyle(MD.onSurface).padding(.horizontal, 16)
                    Button { if quantity < 10 { quantity += 1 } } label: {
                        Image(systemName: "plus").foregroundStyle(MD.onSurface)
                            .frame(width: 36, height: 36).background(MD.surface, in: Circle())
                    }
                }
                .padding(.horizontal, 4).padding(.vertical, 2)
                .background(MD.surfaceVariant, in: Capsule())
            }
            Button {
                vm.addToCart(product, quantity: quantity)
                router.goToCart()
            } label: {
                Text("Add to Cart").fontWeight(.semibold)
                    .frame(maxWidth: .infinity).frame(height: 56)
                    .background(MD.primary, in: RoundedRectangle(cornerRadius: Radius.sm, style: .continuous))
                    .foregroundStyle(MD.onPrimary)
            }
            .accessibilityIdentifier("product_detail_add_to_cart_button")
        }
        .padding(16)
        .background(MD.background)
        .overlay(Rectangle().fill(MD.outlineVariant).frame(height: 1), alignment: .top)
    }
}
