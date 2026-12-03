
import SwiftUI

struct SettingsView: View {

    @AppStorage("appAppearance")
    private var appAppearance = "System"

    @State private var biometricManager = BiometricManager()

    var body: some View {

        NavigationStack {

            Form {

                // MARK: Appearance

                Section("Appearance") {

                    Picker(
                        "App Theme",
                        selection: $appAppearance
                    ) {

                        Text("System Default").tag("System")
                        Text("Light Mode").tag("Light")
                        Text("Dark Mode").tag("Dark")
                    }
                    .pickerStyle(.menu)

                    Text("Choose how Vocabulary Trainer should look.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                // MARK: Biometric Authentication

                Section("Security") {

                    HStack {

                        Image(
                            systemName: biometricManager.biometricType == "Face ID"
                                ? "faceid"
                                : "touchid"
                        )
                        .font(.title2)
                        .foregroundStyle(.blue)

                        VStack(alignment: .leading) {

                            Text(biometricManager.biometricType)
                                .font(.headline)

                            Text("Use biometrics to login securely.")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()
                    }

                    Toggle(
                        "Enable \(biometricManager.biometricType)",
                        isOn: Binding(
                            get: {
                                biometricManager.isBiometricEnabled
                            },
                            set: { newValue in

                                if newValue {
                                    biometricManager.enableBiometric()
                                } else {
                                    biometricManager.disableBiometric()
                                }
                            }
                        )
                    )
                }

                // MARK: About

                Section("About") {

                    HStack {

                        Text("App Name")

                        Spacer()

                        Text("Vocabulary Trainer")
                            .foregroundStyle(.secondary)
                    }

                    HStack {

                        Text("Version")

                        Spacer()

                        Text("1.0")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Settings")
        }
        .onAppear {
            biometricManager.checkBiometricType()
        }
    }
}
