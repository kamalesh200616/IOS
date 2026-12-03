
import Foundation
import SwiftUI
import Security

@MainActor
@Observable
final class AuthManager {

    var isLoggedIn = false
    var currentUser = ""

    private let emailKey = "registeredEmail"
    private let nameKey = "registeredName"
    private let passwordKey = "userPassword"

    init() {
        isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
        currentUser = UserDefaults.standard.string(forKey: nameKey) ?? ""
    }

    // MARK: Sign Up

    func signUp(name: String, email: String, password: String) -> String? {

        guard !name.isEmpty, !email.isEmpty, !password.isEmpty else {
            return "Please fill all fields."
        }

        guard password.count >= 6 else {
            return "Password must contain at least 6 characters."
        }

        if UserDefaults.standard.string(forKey: emailKey) != nil {
            return "An account already exists on this device."
        }

        guard savePassword(password) else {
            return "Unable to securely save password."
        }

        UserDefaults.standard.set(email.lowercased(), forKey: emailKey)
        UserDefaults.standard.set(name, forKey: nameKey)

        return login(email: email, password: password)
            ? nil : "Account created, but login failed."
    }

    // MARK: Normal Login

    func login(email: String, password: String) -> Bool {

        let savedEmail = UserDefaults.standard.string(forKey: emailKey) ?? ""

        guard email.lowercased() == savedEmail,
              verifyPassword(password) else {
            return false
        }

        completeLogin()
        return true
    }

    // MARK: Biometric Login

    func biometricLogin() {
        let savedEmail = UserDefaults.standard.string(forKey: emailKey) ?? ""

        guard !savedEmail.isEmpty,
              UserDefaults.standard.bool(forKey: "biometricEnabled") else {
            return
        }

        completeLogin()
    }

    // MARK: Complete Login Session

    private func completeLogin() {
        isLoggedIn = true
        currentUser = UserDefaults.standard.string(forKey: nameKey) ?? ""
        UserDefaults.standard.set(true, forKey: "isLoggedIn")
    }

    // MARK: Logout

    func logout() {
        isLoggedIn = false
        currentUser = ""
        UserDefaults.standard.set(false, forKey: "isLoggedIn")
    }

    // MARK: Save Password in Keychain

    private func savePassword(_ password: String) -> Bool {

        let data = Data(password.utf8)

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: passwordKey,
            kSecValueData as String: data
        ]

        SecItemDelete(query as CFDictionary)

        return SecItemAdd(query as CFDictionary, nil) == errSecSuccess
    }

    // MARK: Verify Password

    private func verifyPassword(_ password: String) -> Bool {

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: passwordKey,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var result: AnyObject?

        let status = SecItemCopyMatching(
            query as CFDictionary,
            &result
        )

        guard status == errSecSuccess,
              let data = result as? Data,
              let savedPassword = String(data: data, encoding: .utf8) else {
            return false
        }

        return password == savedPassword
    }
}

