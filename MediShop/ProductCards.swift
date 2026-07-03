import SwiftUI

struct ProductCardLinear: View {
    let product: Product
    let onOpen: () -> Void
    let onAdd: () -> Void

    var body: some View {
        Button(action: onOpen) {
            VStack(alignment: .leading, spacing: 0) {
                ProductImage(url: product.imageURL, contentMode: .fit)
                    .frame(height: 140)
                    .frame(maxWidth: .infinity)
                VStack(alignment: .leading, spacing: 2) {
                    Text(product.name).font(.subheadline).fontWeight(.semibold)
                        .foregroundStyle(MD.onSurface).lineLimit(1)
                    Text(product.category).font(.caption).foregroundStyle(MD.onSurfaceVariant)
                    HStack {
                        Text("$\(trimmed(product.price))").font(.headline).fontWeight(.bold)
                            .foregroundStyle(MD.onSurface)
                        Spacer()
                        Button(action: onAdd) {
                            Image(systemName: "plus").font(.system(size: 15, weight: .bold))
                                .foregroundStyle(MD.onSurface)
                                .frame(width: 32, height: 32)
                                .background(MD.surfaceVariant, in: Circle())
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.top, 10)
                }
                .padding(12)
            }
            .frame(width: 180)
            .background(MD.surface)
            .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Radius.md, style: .continuous)
                    .stroke(MD.outlineVariant, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

struct ProductCardGrid: View {
    let product: Product
    let onOpen: () -> Void
    let onAdd: () -> Void

    var body: some View {
        Button(action: onOpen) {
            VStack(alignment: .leading, spacing: 0) {
                ZStack(alignment: .topLeading) {
                    ProductImage(url: product.imageURL, contentMode: .fit)
                        .frame(height: 140)
                        .frame(maxWidth: .infinity)
                    if product.isBestSeller {
                        badge("BEST SELLER", bg: MD.tertiaryContainer, fg: MD.onTertiaryContainer)
                    } else if product.isGeneric {
                        badge("GENERIC", bg: MD.secondaryContainer, fg: MD.onSecondaryContainer)
                    }
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text(product.name).font(.subheadline).fontWeight(.semibold)
                        .foregroundStyle(MD.onSurface).lineLimit(1)
                    Text(product.description).font(.caption).foregroundStyle(MD.onSurfaceVariant).lineLimit(1)
                    HStack(alignment: .bottom) {
                        VStack(alignment: .leading, spacing: 0) {
                            if let old = product.oldPrice {
                                Text("$\(trimmed(old))").font(.caption2).strikethrough()
                                    .foregroundStyle(MD.outline)
                            } else {
                                Spacer().frame(height: 14)
                            }
                            Text("$\(trimmed(product.price))").font(.headline).fontWeight(.bold)
                                .foregroundStyle(MD.primary)
                        }
                        Spacer()
                        Button(action: onAdd) {
                            Image(systemName: "plus").font(.system(size: 15, weight: .bold))
                                .foregroundStyle(MD.onPrimaryContainer)
                                .frame(width: 32, height: 32)
                                .background(MD.primaryContainer, in: Circle())
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.top, 10)
                }
                .padding(12)
            }
            .background(MD.surface)
            .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Radius.md, style: .continuous)
                    .stroke(MD.outlineVariant, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }

    private func badge(_ text: String, bg: Color, fg: Color) -> some View {
        Text(text)
            .font(.system(size: 9, weight: .bold))
            .foregroundStyle(fg)
            .padding(.horizontal, 6).padding(.vertical, 2)
            .background(bg, in: Capsule())
            .padding(8)
    }
}

/// Mirrors Kotlin's "$${price}" — drops a trailing ".0" but keeps real decimals.
func trimmed(_ value: Double) -> String {
    if value == value.rounded() { return String(format: "%.1f", value) }
    return String(value)
}
