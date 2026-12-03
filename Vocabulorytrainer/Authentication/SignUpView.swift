
import SwiftUI

struct SignUpView: View {

    @Environment(AuthManager.self) private var authManager
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var errorMessage = ""

    var body: some View {

        VStack(spacing: 20) {

            Image(systemName: "person.crop.circle.badge.plus")
                .font(.system(size: 60))
                .foregroundStyle(.blue)

            Text("Create Account")
                .font(.largeTitle)
                .fontWeight(.bold)

            TextField("Full Name", text: $name)
                .textFieldStyle(.roundedBorder)

            TextField("Email Address", text: $email)
                .autocorrectionDisabled()
                .textFieldStyle(RoundedBorderTextFieldStyle())

            SecureField("Password (minimum 6 characters)", text: $password)
                .textFieldStyle(.roundedBorder)

            SecureField("Confirm Password", text: $confirmPassword)
                .textFieldStyle(.roundedBorder)

            if !errorMessage.isEmpty {
                Text(errorMessage)
                    .foregroundStyle(.red)
                    .font(.caption)
            }

            Button("Create Account") {

                guard password == confirmPassword else {
                    errorMessage = "Passwords do not match."
                    return
                }

                if let error = authManager.signUp(
                    name: name,
                    email: email,
                    password: password
                ) {
                    errorMessage = error
                } else {
                    dismiss()
                }
            }
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding()
            .background(.blue)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))

            Spacer()
        }
        .padding(25)
        .navigationTitle("Sign Up")
        
    }
}

