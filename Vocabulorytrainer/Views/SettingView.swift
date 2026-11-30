import SwiftUI

struct SettingsView: View {

    @AppStorage("appAppearance") private var appAppearance = "System"

    var body: some View {
        NavigationStack {
            Form {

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
    }
}

