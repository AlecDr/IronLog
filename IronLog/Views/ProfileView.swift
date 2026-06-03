import SwiftUI
import SwiftData

struct ProfileView: View {
    @Environment(AuthManager.self) private var auth
    @Environment(\.modelContext) private var context
    @Query private var profiles: [UserProfile]

    @State private var showResetConfirm = false

    private var profile: UserProfile? { profiles.first }

    var body: some View {
        NavigationStack {
            Form {
                Section("Account") {
                    LabeledContent("Name", value: profile?.name ?? "—")
                    if let created = profile?.createdAt {
                        LabeledContent("Member since", value: created.formatted(date: .abbreviated, time: .omitted))
                    }
                    if let profile {
                        Toggle("Use metric (kg)", isOn: Binding(
                            get: { profile.usesMetric },
                            set: { profile.usesMetric = $0; try? context.save() }
                        ))
                    }
                }

                Section {
                    Button("Lock Now", systemImage: "lock.fill") {
                        auth.lock()
                    }
                }

                Section {
                    Button("Reset App", systemImage: "trash", role: .destructive) {
                        showResetConfirm = true
                    }
                } footer: {
                    Text("Removes your account and all workouts from this device.")
                }
            }
            .navigationTitle("Profile")
            .confirmationDialog(
                "Reset everything?",
                isPresented: $showResetConfirm,
                titleVisibility: .visible
            ) {
                Button("Delete all data", role: .destructive) { resetApp() }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("This deletes your account and every workout, including custom ones. This can't be undone.")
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
