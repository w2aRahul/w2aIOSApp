import SwiftUI

struct SettingsView: View {
    @State private var darkMode = false
    @State private var pushNotifications = true

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                Text("Settings").font(.title2).fontWeight(.bold).foregroundStyle(MD.onSurface).padding(.top, 16)
                Text("Manage your preferences and app configurations.")
                    .font(.body).foregroundStyle(MD.onSurfaceVariant).padding(.bottom, 24)

                Text("PREFERENCES").font(.caption).foregroundStyle(MD.onSurfaceVariant)
                    .padding(.bottom, 8).padding(.leading, 8)

                SurfaceCard {
                    VStack(spacing: 0) {
                        SettingsToggleRow(icon: "moon.fill", title: "Dark Mode",
                                          subtitle: "Adjust appearance for low-light environments",
                                          isOn: $darkMode)
                        Divider().overlay(MD.outlineVariant)
                        SettingsToggleRow(icon: "bell.fill", title: "Push Notifications",
                                          subtitle: "Receive alerts for order updates and reminders",
                                          isOn: $pushNotifications)
                        Divider().overlay(MD.outlineVariant)
                        HStack {
                            Image(systemName: "globe").foregroundStyle(MD.primary)
                                .frame(width: 40, height: 40).background(MD.surfaceVariant, in: Circle())
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Language").font(.headline).fontWeight(.medium).foregroundStyle(MD.onSurface)
                                Text("Select your preferred language").font(.subheadline).foregroundStyle(MD.onSurfaceVariant)
                            }
                            .padding(.leading, 16)
                            Spacer()
                            Text("English (US)").font(.subheadline).foregroundStyle(MD.primary)
                            Image(systemName: "chevron.down").foregroundStyle(MD.onSurfaceVariant)
                        }
                        .padding(20)
                    }
                }
                .padding(.bottom, 24)

                Text("ABOUT").font(.caption).foregroundStyle(MD.onSurfaceVariant)
                    .padding(.bottom, 8).padding(.leading, 8)

                SurfaceCard {
                    VStack(spacing: 16) {
                        Image(systemName: "cross.case.fill").font(.system(size: 40))
                            .foregroundStyle(MD.onPrimaryContainer)
                            .frame(width: 80, height: 80)
                            .background(MD.primaryContainer, in: RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
                        Text("MediShop").font(.title3).fontWeight(.bold).foregroundStyle(MD.onSurface)
                        Text("Version 2.4.1 (Build 4092)").font(.subheadline).foregroundStyle(MD.onSurfaceVariant)
                        Text("MediShop provides secure, reliable access to your pharmacy needs. Our platform ensures rigorous data protection and compliance with clinical standards for your peace of mind.")
                            .font(.subheadline).multilineTextAlignment(.center).foregroundStyle(MD.onSurfaceVariant)

                        aboutButton(icon: "doc.text", title: "Terms of Service")
                        aboutButton(icon: "checkmark.shield", title: "Privacy Policy")
                    }
                    .padding(24)
                    .frame(maxWidth: .infinity)
                }
            }
            .padding(.horizontal, 16)
        }
        .background(MD.background)
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func aboutButton(icon: String, title: String) -> some View {
        Button { } label: {
            HStack(spacing: 8) {
                Image(systemName: icon).font(.system(size: 15))
                Text(title)
            }
            .frame(maxWidth: .infinity).frame(height: 48)
            .overlay(Capsule().stroke(MD.outlineVariant, lineWidth: 1))
            .foregroundStyle(MD.onSurface)
        }
    }
}

struct SettingsToggleRow: View {
    let icon: String
    let title: String
    let subtitle: String
    @Binding var isOn: Bool

    var body: some View {
        HStack {
            Image(systemName: icon).foregroundStyle(MD.primary)
                .frame(width: 40, height: 40).background(MD.surfaceVariant, in: Circle())
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.headline).fontWeight(.medium).foregroundStyle(MD.onSurface)
                Text(subtitle).font(.subheadline).foregroundStyle(MD.onSurfaceVariant)
            }
            .padding(.leading, 16)
            Spacer()
            Toggle("", isOn: $isOn).labelsHidden().tint(MD.primary)
        }
        .padding(20)
    }
}
