import SwiftUI
import SwiftData

/// First-launch screen: create the single local account/profile.
struct RegistrationView: View {
    @Environment(AuthManager.self) private var auth
    @Environment(\.modelContext) private var context

    @State private var name = ""
    @State private var usesMetric = false

    private var canContinue: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Text("Welcome to IronLog 💪")
                        .font(.title2.bold())
                    Text("Create a local account on this device. Your data stays on your phone and is unlocked with Face ID.")
                        .foregroundStyle(.secondary)
                        .font(.subheadline)
                }

                Section("Your name") {
                    TextField("e.g. Alex", text: $name)
                        .textInputAutocapitalization(.words)
                }

                Section {
                    Toggle("Use metric (kg)", isOn: $usesMetric)
                }
            }
            .navigationTitle("Get Started")
            .safeAreaInset(edge: .bottom) {
                Button {
                    register()
                } label: {
                    Text("Create Account")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .disabled(!canContinue)
                .padding()
            }
        }
    }

    private func register() {
        let profile = UserProfile(
            name: name.trimmingCharacters(in: .whitespaces),
            usesMetric: usesMetric
        )
        context.insert(profile)
        try? context.save()
        auth.completeRegistration()
    }
}
