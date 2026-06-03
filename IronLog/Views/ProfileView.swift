import SwiftUI
import SwiftData

struct ProfileView: View {
    @Environment(AuthManager.self) private var auth
    @Environment(LocalizationManager.self) private var loc
    @Environment(AppSettings.self) private var settings
    @Environment(\.modelContext) private var context
    @Query private var profiles: [UserProfile]

    @State private var showResetConfirm = false

    private var profile: UserProfile? { profiles.first }

    var body: some View {
        @Bindable var loc = loc
        @Bindable var settings = settings
        NavigationStack {
            Form {
                Section(loc.t(.account)) {
                    LabeledContent(loc.t(.nameField), value: profile?.name ?? "—")
                    if let created = profile?.createdAt {
                        LabeledContent(loc.t(.memberSince),
                                       value: created.formatted(date: .abbreviated, time: .omitted))
                    }
                    if let profile {
                        Toggle(loc.t(.useMetric), isOn: Binding(
                            get: { profile.usesMetric },
                            set: { profile.usesMetric = $0; try? context.save() }
                        ))
                    }
                }

                Section {
                    Picker(loc.t(.language), selection: $loc.language) {
                        ForEach(AppLanguage.allCases) { lang in
                            Text(lang.displayName).tag(lang)
                        }
                    }
                    Picker(loc.t(.demonstrations), selection: $settings.animatedDemos) {
                        Text(loc.t(.demoAnimated)).tag(true)
                        Text(loc.t(.demoStatic)).tag(false)
                    }
                }

                Section {
                    Button(loc.t(.lockNow), systemImage: "lock.fill") { auth.lock() }
                }

                Section {
                    Button(loc.t(.resetApp), systemImage: "trash", role: .destructive) {
                        showResetConfirm = true
                    }
                } footer: {
                    Text(loc.t(.resetFooter))
                }
            }
            .navigationTitle(loc.t(.tabProfile))
            .confirmationDialog(
                loc.t(.resetTitle),
                isPresented: $showResetConfirm,
                titleVisibility: .visible
            ) {
                Button(loc.t(.resetConfirm), role: .destructive) { resetApp() }
                Button(loc.t(.cancel), role: .cancel) {}
            } message: {
                Text(loc.t(.resetMessage))
            }
        }
    }

    private func resetApp() {
        try? context.delete(model: Exercise.self)
        try? context.delete(model: WorkoutDay.self)
        try? context.delete(model: Program.self)
        try? context.delete(model: UserProfile.self)
        try? context.save()
        auth.reset()
    }
}
