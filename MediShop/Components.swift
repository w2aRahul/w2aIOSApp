import SwiftUI

// MARK: - Remote product image with a graceful medicine placeholder

struct ProductImage: View {
    let url: String
    var padding: CGFloat = 16
    var contentMode: ContentMode = .fit

    var body: some View {
        ZStack {
            MD.surfaceVariant.opacity(0.5)
            if let u = URL(string: url), !url.isEmpty {
                AsyncImage(url: u) { phase in
                    switch phase {
                    case .success(let image):
                        image.resizable().aspectRatio(contentMode: contentMode).padding(padding)
                    case .empty:
                        ProgressView().tint(MD.primary)
                    case .failure:
                        placeholder
                    @unknown default:
                        placeholder
                    }
                }
            } else {
                placeholder
            }
        }
    }

    private var placeholder: some View {
        Image(systemName: "pills.fill")
            .font(.system(size: 40))
            .foregroundStyle(MD.primary)
    }
}

// MARK: - Circular tinted top-bar button (matches the Android surfaceVariant round icon)

struct CircleIconButton: View {
    let systemName: String
    var tint: Color = MD.onSurfaceVariant
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(tint)
                .frame(width: 40, height: 40)
                .background(MD.surfaceVariant, in: Circle())
        }
    }
}

// MARK: - Small rounded label / chip

struct PillTag: View {
    let text: String
    var background: Color = MD.surfaceVariant
    var foreground: Color = MD.onSurfaceVariant

    var body: some View {
        Text(text)
            .font(.caption).fontWeight(.medium)
            .padding(.horizontal, 12).padding(.vertical, 6)
            .background(background, in: Capsule())
            .foregroundStyle(foreground)
    }
}

// MARK: - Primary pill button label used across the app

struct PrimaryButtonLabel: View {
    let title: String
    var systemImage: String? = nil

    var body: some View {
        HStack(spacing: 8) {
            if let systemImage { Image(systemName: systemImage) }
            Text(title).fontWeight(.semibold)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 56)
        .background(MD.primary, in: Capsule())
        .foregroundStyle(MD.onPrimary)
    }
}

// MARK: - Rounded outlined text field styling helper

struct RoundedField: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(.horizontal, 16).padding(.vertical, 14)
            .background(MD.surface)
            .clipShape(RoundedRectangle(cornerRadius: Radius.sm, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Radius.sm, style: .continuous)
                    .stroke(MD.outlineVariant, lineWidth: 1)
            )
    }
}

extension View {
    func roundedField() -> some View { modifier(RoundedField()) }
}
