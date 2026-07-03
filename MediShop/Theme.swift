import SwiftUI

// MARK: - Hex color helper

extension Color {
    init(hex: UInt) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue: Double(hex & 0xFF) / 255.0,
            opacity: 1.0
        )
    }
}

private func dynamicColor(light: UInt, dark: UInt) -> Color {
    Color(UIColor { trait in
        trait.userInterfaceStyle == .dark
            ? UIColor(Color(hex: dark))
            : UIColor(Color(hex: light))
    })
}

// MARK: - Material 3 color roles (ported 1:1 from the Android MediShop theme)

enum MD {
    static let primary            = dynamicColor(light: 0x001A40, dark: 0xAEC6FF)
    static let onPrimary          = dynamicColor(light: 0xFFFFFF, dark: 0x002E69)
    static let primaryContainer   = dynamicColor(light: 0xD8E2FF, dark: 0x004493)
    static let onPrimaryContainer = dynamicColor(light: 0x001A40, dark: 0xD8E2FF)

    static let secondary            = dynamicColor(light: 0x535E78, dark: 0xBBC6E4)
    static let onSecondary          = dynamicColor(light: 0xFFFFFF, dark: 0x253048)
    static let secondaryContainer   = dynamicColor(light: 0xF3F3FA, dark: 0x3B465F)
    static let onSecondaryContainer = dynamicColor(light: 0x1B1B1F, dark: 0xD7E2FF)

    static let tertiary            = dynamicColor(light: 0x2D1600, dark: 0xE6C09A)
    static let onTertiary          = dynamicColor(light: 0xFFFFFF, dark: 0x412C0B)
    static let tertiaryContainer   = dynamicColor(light: 0xF0E0CF, dark: 0x5A4220)
    static let onTertiaryContainer = dynamicColor(light: 0x2D1600, dark: 0xFFDDB6)

    static let error            = dynamicColor(light: 0xBA1A1A, dark: 0xFFB4AB)
    static let onError          = dynamicColor(light: 0xFFFFFF, dark: 0x690005)
    static let errorContainer   = dynamicColor(light: 0xFFDAD6, dark: 0x93000A)
    static let onErrorContainer = dynamicColor(light: 0x410002, dark: 0xFFDAD6)

    static let background   = dynamicColor(light: 0xFDFBFF, dark: 0x1B1B1F)
    static let onBackground = dynamicColor(light: 0x1B1B1F, dark: 0xE3E2E6)
    static let surface      = dynamicColor(light: 0xFDFBFF, dark: 0x1B1B1F)
    static let onSurface    = dynamicColor(light: 0x1B1B1F, dark: 0xE3E2E6)

    static let surfaceVariant   = dynamicColor(light: 0xF3F3FA, dark: 0x44474E)
    static let onSurfaceVariant = dynamicColor(light: 0x44474E, dark: 0xC4C6D0)
    static let outline          = dynamicColor(light: 0x74777F, dark: 0x8E9099)
    static let outlineVariant   = dynamicColor(light: 0xE1E2EC, dark: 0x44474E)
}

// MARK: - Shared shape constants

enum Radius {
    static let sm: CGFloat = 12
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 28
    static let pill: CGFloat = 50
}

// MARK: - Reusable "card / surface" background

struct SurfaceCard<Content: View>: View {
    var cornerRadius: CGFloat = Radius.lg
    var background: Color = MD.surface
    var borderColor: Color = MD.outlineVariant
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
            .background(background)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(borderColor, lineWidth: 1)
            )
    }
}
