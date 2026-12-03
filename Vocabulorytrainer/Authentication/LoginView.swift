
import SwiftUI

struct LoginView: View {

    @Environment(AuthManager.self) private var authManager

    @State private var biometricManager = BiometricManager()

    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage = ""
    @State private var showSignUp = false

    var body: some View {

        NavigationStack {

            VStack(spacing: 20) {

                Image(systemName: "book.fill")
                    .font(.system(size: 65))
                    .foregroundStyle(.blue)

                Text("Vocabulary Trainer")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Welcome Back!")
                    .font(.title2)

                // Email Field
                TextField("Email Address", text: $email)
                    .autocorrectionDisabled()
                    .textFieldStyle(RoundedBorderTextFieldStyle())

                // Password Field
                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)

                // Error Message
                if !errorMessage.isEmpty {

                    Text(errorMessage)
                        .foregroundStyle(.red)
                        .font(.caption)
                }

                // Email Login
                Button("Login") {

                    if authManager.login(
                        email: email,
                        password: password
                    ) {
                        errorMessage = ""
                    } else {
                        errorMessage = "Invalid email or password."
                    }
                }
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding()
                .background(.blue)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))

                // Biometric Login
                if biometricManager.isBiometricEnabled {

                    Button {

                        biometricManager.authenticate { success in

                            if success {

                                authManager.biometricLogin()
                                errorMessage = ""

                            } else {

                                errorMessage = biometricManager.errorMessage
                            }

                        }

                    } label: {

                        Label(
                            "Login with \(biometricManager.biometricType)",
                            systemImage: biometricManager.biometricType == "Face ID"
                                ? "faceid"
                                : "touchid"
                        )
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                    }
                }

                // Sign Up
                HStack {

                    Text("Don't have an account?")

                    Button("Sign Up") {
                        showSignUp = true
                    }
                    .foregroundStyle(.blue)
                }
            }
            .padding(25)
            .navigationDestination(isPresented: $showSignUp) {
                SignUpView()
            }
        }
    }
}
