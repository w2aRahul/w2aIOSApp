import SwiftUI

struct LoginView: View {
    @EnvironmentObject private var session: SessionState

    @State private var email = "test@medishop.com"
    @State private var password = "Test@123"
    @State private var passwordVisible = false
    @State private var rememberMe = false
    @State private var emailError: String?
    @State private var passwordError: String?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // Brand
                HStack(spacing: 16) {
                    Image(systemName: "cross.case.fill")
                        .font(.system(size: 22))
                        .foregroundStyle(MD.onPrimaryContainer)
                        .frame(width: 48, height: 48)
                        .background(MD.primaryContainer, in: RoundedRectangle(cornerRadius: Radius.sm, style: .continuous))
                    VStack(alignment: .leading, spacing: 2) {
                        Text("MediShop").font(.system(size: 28, weight: .bold)).foregroundStyle(MD.primary)
                        Text("by Way2Automation").font(.subheadline).foregroundStyle(MD.onSurfaceVariant)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.bottom, 24)

                Text("Welcome Back").font(.title2).fontWeight(.semibold).foregroundStyle(MD.onSurface)
                Text("Sign in to the Practice Portal")
                    .font(.body).foregroundStyle(MD.onSurfaceVariant)
                    .padding(.top, 6).padding(.bottom, 28)

                // Email
                TextField("Email Address", text: $email)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                    .autocorrectionDisabled()
                    .roundedField()
                    .accessibilityIdentifier("email_id")
                    .onChange(of: email) { _ in emailError = nil }
                if let emailError { fieldError(emailError) }
                Spacer().frame(height: 16)

                // Password
                HStack {
                    Group {
                        if passwordVisible { TextField("Password", text: $password) }
                        else { SecureField("Password", text: $password) }
                    }
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    Button { passwordVisible.toggle() } label: {
                        Image(systemName: passwordVisible ? "eye" : "eye.slash")
                            .foregroundStyle(MD.onSurfaceVariant)
                    }
                }
                .roundedField()
                .accessibilityIdentifier("password_id")
                .onChange(of: password) { _ in passwordError = nil }
                if let passwordError { fieldError(passwordError) }
                Spacer().frame(height: 16)

                // Remember + forgot
                HStack {
                    Button { rememberMe.toggle() } label: {
                        HStack(spacing: 8) {
                            Image(systemName: rememberMe ? "checkmark.square.fill" : "square")
                                .foregroundStyle(rememberMe ? MD.primary : MD.onSurfaceVariant)
                            Text("Remember me").font(.subheadline).foregroundStyle(MD.onSurfaceVariant)
                        }
                    }
                    .accessibilityIdentifier("remember_me_checkbox")
                    Spacer()
                    Button("Forgot password?") {}
                        .font(.subheadline)
                        .accessibilityIdentifier("forgot_password_button")
                }
                .padding(.vertical, 24)

                // Sign in
                Button(action: signIn) {
                    HStack(spacing: 8) {
                        Text("Sign In").fontWeight(.semibold)
                        Image(systemName: "arrow.right").font(.system(size: 16))
                    }
                    .frame(maxWidth: .infinity).frame(height: 56)
                    .background(MD.primary, in: Capsule())
                    .foregroundStyle(MD.onPrimary)
                }
                .accessibilityIdentifier("signin_button")

                Text("Default username: trainer@way2automation.com\nPassword: way2automation")
                    .font(.footnote)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(MD.onSurfaceVariant)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 16)

                // Divider
                HStack {
                    Rectangle().fill(MD.outlineVariant).frame(height: 1)
                    Text("FOR NEW PRACTICES").font(.caption).foregroundStyle(MD.onSurfaceVariant)
                        .fixedSize().padding(.horizontal, 12)
                    Rectangle().fill(MD.outlineVariant).frame(height: 1)
                }
                .padding(.vertical, 32)

                HStack {
                    Spacer()
                    Text("Don't have an account?").foregroundStyle(MD.onSurfaceVariant)
                    NavigationLink(value: "signup") {
                        Text("Register Clinic").fontWeight(.semibold)
                    }
                    .accessibilityIdentifier("login_register_link")
                    Spacer()
                }
            }
            .padding(.horizontal, 24)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(MD.background)
        .navigationDestination(for: String.self) { _ in SignUpView() }
    }

    private func fieldError(_ msg: String) -> some View {
        Text(msg).font(.caption).foregroundStyle(MD.error).padding(.top, 4)
    }

    private func signIn() {
        emailError = email.isEmpty ? "Email is required" : nil
        passwordError = password.isEmpty ? "Password is required" : nil
        guard emailError == nil, passwordError == nil else { return }

        if email == "trainer@way2automation.com" && password == "way2automation" {
            withAnimation { session.phase = .main }
        } else {
            emailError = "Invalid credentials"
            passwordError = "Invalid credentials"
        }
    }
}

struct SignUpView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var email = ""
    @State private var mobile = ""
    @State private var password = ""
    @State private var confirmPassword = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                Image(systemName: "cross.case.fill")
                    .font(.system(size: 32))
                    .foregroundStyle(MD.onPrimaryContainer)
                    .frame(width: 64, height: 64)
                    .background(MD.primaryContainer, in: RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
                    .padding(.top, 8)

                Text("MediShop by Way2Automation")
                    .font(.title3).fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(MD.onSurface)
                    .padding(.top, 16)
                Text("Secure access to clinical resources.")
                    .font(.body).foregroundStyle(MD.onSurfaceVariant)
                    .padding(.top, 8).padding(.bottom, 28)

                TextField("Full Name", text: $name)
                    .roundedField().accessibilityIdentifier("signup_name_input")
                Spacer().frame(height: 12)
                TextField("Email Address", text: $email)
                    .keyboardType(.emailAddress).textInputAutocapitalization(.never).autocorrectionDisabled()
                    .roundedField().accessibilityIdentifier("email_id")
                Spacer().frame(height: 12)
                TextField("Mobile Number", text: $mobile)
                    .keyboardType(.phonePad)
                    .roundedField().accessibilityIdentifier("signup_mobile_input")
                Spacer().frame(height: 12)
                SecureField("Password", text: $password)
                    .roundedField().accessibilityIdentifier("signup_password_input")
                Spacer().frame(height: 12)
                SecureField("Confirm Password", text: $confirmPassword)
                    .roundedField().accessibilityIdentifier("signup_confirm_password_input")
                Spacer().frame(height: 28)

                Button { dismiss() } label: {
                    PrimaryButtonLabel(title: "Create Account")
                }
                .accessibilityIdentifier("signup_button")

                HStack {
                    Text("Already have an account?").foregroundStyle(MD.onSurfaceVariant)
                    Button("Sign In") { dismiss() }
                        .fontWeight(.semibold)
                        .accessibilityIdentifier("signup_signin_link")
                }
                .padding(.top, 20)
            }
            .padding(.horizontal, 24)
        }
        .frame(maxWidth: .infinity)
        .background(MD.background)
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}
