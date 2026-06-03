import SwiftUI
import SwiftData

/// First-launch screen: create the single local account/profile.
struct RegistrationView: View {
    @Environment(AuthManager.self) private var auth
    @Environment(LocalizationManager.self) private var loc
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
                    Text(loc.t(.welcomeTitle)).font(.title2.bold())
                    Text(loc.t(.welcomeBody))
                        .foregroundStyle(.secondary).font(.subheadline)
                }
                Section(loc.t(.yourName)) {
                    TextField(loc.t(.namePlaceholder), text: $name)
                        .textInputAutocapitalization(.words)
                }
                Section {
                    Toggle(loc.t(.useMetric), isOn: $usesMetric)
                }
            }
            .navigationTitle(loc.t(.getStartedTitle))
            .safeAreaInset(edge: .bottom) {
                Button {
                    register()
                } label: {
                    Text(loc.t(.createAccount)).frame(maxWidth: .infinity)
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
