import SwiftUI

struct AuthSheetView: View {
    @Binding var mode: AuthMode
    @EnvironmentObject var toastManager: ToastManager
    @Environment(\.dismiss) private var dismiss

    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var emailError: String?
    @State private var passwordError: String?
    @State private var shakeEmail = false
    @State private var shakePassword = false

    private func validate() -> Bool {
        emailError = nil
        passwordError = nil
        var valid = true
        if !email.contains("@") || !email.contains(".") {
            emailError = "请输入有效的邮箱地址"
            shakeEmail = true
            valid = false
        }
        if password.count < 6 {
            passwordError = "密码至少6位"
            shakePassword = true
            valid = false
        }
        if mode == .signup && password != confirmPassword {
            passwordError = "两次密码不一致"
            shakePassword = true
            valid = false
        }
        if !valid { Haptics.error() }
        return valid
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // Tabs
                Picker("Auth Mode", selection: $mode) {
                    Text("Sign Up").tag(AuthMode.signup)
                    Text("Log In").tag(AuthMode.login)
                }
                .pickerStyle(.segmented)

                // Form
                VStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Email")
                            .font(.subheadline.weight(.medium))
                        TextField("your@email.com", text: $email)
                            .textFieldStyle(.roundedBorder)
                            .textContentType(.emailAddress)
                            .autocapitalization(.none)
                            .keyboardType(.emailAddress)
                            .accessibilityLabel("Email address")
                            .accessibilityHint("Enter your email address for your account")
                            .offset(x: shakeEmail ? -5 : 0)
                            .animation(.default.repeatCount(3, autoreverses: true).speed(6), value: shakeEmail)
                            .onChange(of: email) {
                                shakeEmail = false
                                emailError = nil
                            }
                        if let emailError {
                            Text(emailError)
                                .foregroundStyle(.red)
                                .font(.caption)
                        }
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Password")
                            .font(.subheadline.weight(.medium))
                        SecureField("••••••••", text: $password)
                            .textFieldStyle(.roundedBorder)
                            .textContentType(mode == .signup ? .newPassword : .password)
                            .accessibilityLabel("Password")
                            .accessibilityHint(mode == .signup ? "Create a password with at least 6 characters" : "Enter your account password")
                            .offset(x: shakePassword ? -5 : 0)
                            .animation(.default.repeatCount(3, autoreverses: true).speed(6), value: shakePassword)
                            .onChange(of: password) {
                                shakePassword = false
                                passwordError = nil
                            }
                        if let passwordError {
                            Text(passwordError)
                                .foregroundStyle(.red)
                                .font(.caption)
                        }
                    }

                    if mode == .signup {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Confirm Password")
                                .font(.subheadline.weight(.medium))
                            SecureField("••••••••", text: $confirmPassword)
                                .textFieldStyle(.roundedBorder)
                                .textContentType(.newPassword)
                                .accessibilityLabel("Confirm password")
                                .accessibilityHint("Re-enter your password to confirm it matches")
                        }
                    }

                    Button(action: submit) {
                        Text(mode == .signup ? "Create Account" : "Log In")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .foregroundStyle(.white)
                            .background(
                                LinearGradient(colors: [.purple, .pink],
                                               startPoint: .leading, endPoint: .trailing)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .accessibilityLabel(mode == .signup ? "Create Account" : "Log In")
                    .accessibilityHint(mode == .signup ? "Submit the form to create a new account" : "Submit the form to log into your account")
                }

                // Divider
                HStack {
                    Rectangle().frame(height: 0.5).foregroundStyle(Color.secondary.opacity(0.3))
                    Text("or continue with")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize()
                    Rectangle().frame(height: 0.5).foregroundStyle(Color.secondary.opacity(0.3))
                }

                // Social buttons
                HStack(spacing: 12) {
                    SocialButton(title: "🔵 Google")
                    SocialButton(title: "🐦 Twitter")
                }

                Text("By signing up, you agree to our Terms and Privacy Policy")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                    .multilineTextAlignment(.center)

                Spacer()
            }
            .padding(24)
            .navigationTitle(mode == .signup ? "Create Account" : "Welcome Back")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium, .large])
    }

    private func submit() {
        guard validate() else { return }
        dismiss()
        let message = mode == .signup
            ? "🎉 Account created! Check your email."
            : "✅ Welcome back!"
        toastManager.show(message)
    }
}

private struct SocialButton: View {
    let title: String

    var body: some View {
        Button(action: {}) {
            Text(title)
                .font(.subheadline.weight(.medium))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(Color(.secondarySystemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color(.separator), lineWidth: 0.5)
                )
        }
        .foregroundStyle(.primary)
    }
}
