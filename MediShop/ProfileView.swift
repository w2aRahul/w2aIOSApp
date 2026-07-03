import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var router: AppRouter
    @EnvironmentObject private var vm: ShopViewModel
    @EnvironmentObject private var session: SessionState

    private let avatarURL = "https://lh3.googleusercontent.com/aida-public/AB6AXuAtEKHQMMbyzYTArXCSYxaFYbdBmYzxa0Ehy_92xAwPxhTS9J8lzybYZRF_dpOKrum0Q3xw6thURmsvbE6j9gamxQEe619GBYp0KrRJ0d1NTytC9JcCLFxvwAZSGPW5s2uhMO0ncMNz6zwlbiZoWTviSbMXG-iUGP3GuGyVVxyhIlWFK2-rMYQXsbS6c8kdeH7pDYbJZsva6REBOI2rAs3LNu69Sf4KAjCT_1dWQQZ1-8AgeETIA0HW9LfqmdyBl36gYskXfMhLBthE"

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                // Profile header card
                SurfaceCard {
                    VStack(spacing: 16) {
                        AsyncImage(url: URL(string: avatarURL)) { image in
                            image.resizable().aspectRatio(contentMode: .fill)
                        } placeholder: {
                            Image(systemName: "person.fill").font(.system(size: 40)).foregroundStyle(MD.onSurfaceVariant)
                        }
                        .frame(width: 112, height: 112)
                        .background(MD.surfaceVariant)
                        .clipShape(Circle())

                        Text(vm.userProfile.name).font(.title3).fontWeight(.bold).foregroundStyle(MD.onSurface)

                        infoPill(icon: "envelope.fill", text: vm.userProfile.email)
                            .accessibilityIdentifier("email_id")
                        infoPill(icon: "iphone", text: vm.userProfile.phone)

                        Button {
                            router.profilePath.append(.editProfile)
                        } label: {
                            HStack(spacing: 8) {
                                Image(systemName: "pencil").font(.system(size: 15))
                                Text("Edit Profile Details")
                            }
                            .frame(maxWidth: .infinity).frame(height: 48)
                            .background(MD.primaryContainer, in: Capsule())
                            .foregroundStyle(MD.onPrimaryContainer)
                        }
                        .padding(.top, 8)
                    }
                    .padding(24)
                }
                .padding(.top, 16)

                // Menu card
                SurfaceCard {
                    VStack(spacing: 0) {
                        ProfileMenuRow(icon: "cross.case.fill", title: "My Prescriptions") {}
                        rowDivider
                        ProfileMenuRow(icon: "shippingbox.fill", title: "Delivery Addresses") {
                            router.profilePath.append(.deliveryAddresses)
                        }
                        rowDivider
                        ProfileMenuRow(icon: "creditcard.fill", title: "Payment Methods") {}
                        rowDivider
                        ProfileMenuRow(icon: "bell.fill", title: "Notifications") {}
                        rowDivider
                        ProfileMenuRow(icon: "gearshape.fill", title: "Settings") {
                            router.profilePath.append(.settings)
                        }
                    }
                }

                Button {
                    withAnimation {
                        router.returnHome()
                        session.phase = .auth
                    }
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "rectangle.portrait.and.arrow.right")
                        Text("Logout").fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity).frame(height: 56)
                    .overlay(Capsule().stroke(MD.error, lineWidth: 1))
                    .foregroundStyle(MD.error)
                }
                .padding(.bottom, 16)
            }
            .padding(.horizontal, 16)
        }
        .background(MD.background)
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { router.profilePath.append(.settings) } label: {
                    Image(systemName: "gearshape.fill").foregroundStyle(MD.onSurfaceVariant)
                }
            }
        }
    }

    private var rowDivider: some View {
        Divider().overlay(MD.outlineVariant)
    }

    private func infoPill(icon: String, text: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon).foregroundStyle(MD.onSurfaceVariant)
            Text(text).font(.subheadline).foregroundStyle(MD.onSurface)
        }
        .padding(.horizontal, 16).padding(.vertical, 8)
        .background(MD.surfaceVariant.opacity(0.5), in: Capsule())
    }
}

struct ProfileMenuRow: View {
    let icon: String
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon).foregroundStyle(MD.primary)
                    .frame(width: 40, height: 40).background(MD.surfaceVariant, in: Circle())
                Text(title).font(.headline).fontWeight(.medium).foregroundStyle(MD.onSurface)
                    .padding(.leading, 16)
                Spacer()
                Image(systemName: "chevron.right").foregroundStyle(MD.onSurfaceVariant)
            }
            .padding(20)
        }
        .buttonStyle(.plain)
    }
}

struct EditProfileView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var vm: ShopViewModel

    @State private var name = ""
    @State private var email = ""
    @State private var phone = ""

    var body: some View {
        VStack(spacing: 16) {
            TextField("Full Name", text: $name).roundedField()
                .accessibilityIdentifier("edit_profile_name_input")
            TextField("Email Address", text: $email).roundedField()
                .textInputAutocapitalization(.never).autocorrectionDisabled()
                .accessibilityIdentifier("email_id")
            TextField("Phone Number", text: $phone).roundedField()
                .accessibilityIdentifier("edit_profile_phone_input")

            Button {
                vm.updateProfile(name: name, email: email, phone: phone)
                dismiss()
            } label: {
                PrimaryButtonLabel(title: "Save Changes")
            }
            .accessibilityIdentifier("edit_profile_save_button")
            .padding(.top, 8)

            Spacer()
        }
        .padding(.horizontal, 24).padding(.top, 24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(MD.background)
        .navigationTitle("Edit Profile")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            name = vm.userProfile.name
            email = vm.userProfile.email
            phone = vm.userProfile.phone
        }
    }
}
