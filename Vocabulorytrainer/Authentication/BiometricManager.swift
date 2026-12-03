
import Foundation
import LocalAuthentication

@MainActor
@Observable
final class BiometricManager {

    var isBiometricEnabled = false
    var biometricType = "Biometric Authentication"
    var errorMessage = ""

    private let enabledKey = "biometricEnabled"

    init() {
        isBiometricEnabled = UserDefaults.standard.bool(forKey: enabledKey)
        checkBiometricType()
    }

    // MARK: Check Biometric Type

    func checkBiometricType() {

        let context = LAContext()
        var error: NSError?

        if context.canEvaluatePolicy(
            .deviceOwnerAuthenticationWithBiometrics,
            error: &error
        ) {

            switch context.biometryType {

            case .faceID:
                biometricType = "Face ID"

            case .touchID:
                biometricType = "Touch ID"

            default:
                biometricType = "Biometric Authentication"
            }

        } else {
            biometricType = "Biometric Authentication"
        }
    }

    // MARK: Enable Biometric

    func enableBiometric() {
        isBiometricEnabled = true
        UserDefaults.standard.set(true, forKey: enabledKey)
    }

    // MARK: Disable Biometric

    func disableBiometric() {
        isBiometricEnabled = false
        UserDefaults.standard.set(false, forKey: enabledKey)
    }

    // MARK: Biometric / Device Password Authentication

    func authenticate(completion: @escaping (Bool) -> Void) {

        let context = LAContext()
        var error: NSError?

        guard context.canEvaluatePolicy(
            .deviceOwnerAuthentication,
            error: &error
        ) else {

            errorMessage = error?.localizedDescription
                ?? "Authentication is not available."

            completion(false)
            return
        }

        context.evaluatePolicy(
            .deviceOwnerAuthentication,
            localizedReason: "Login to Vocabulary Trainer"
        ) { success, authenticationError in

            Task { @MainActor in

                if success {

                    self.errorMessage = ""
                    completion(true)

                } else {

                    self.errorMessage = authenticationError?.localizedDescription
                        ?? "Authentication failed."

                    completion(false)
                }
            }
        }
    }
}
