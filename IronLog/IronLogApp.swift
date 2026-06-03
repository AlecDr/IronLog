import SwiftUI
import SwiftData

@main
struct IronLogApp: App {
    let container: ModelContainer
    @State private var auth = AuthManager()

    init() {
        do {
            container = try ModelContainer(
                for: UserProfile.self, Program.self, WorkoutDay.self, Exercise.self
            )
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
        // Seed prepopulated workouts on first launch.
        SeedData.seedIfNeeded(context: container.mainContext)

        #if DEBUG
        // UI-test scaffolding: launch with IRONLOG_UITEST=1 to skip the Face ID
        // gate and auto-create a profile, so the main screens can be exercised
        // without manual interaction. Never compiled into release builds.
        if ProcessInfo.processInfo.environment["IRONLOG_UITEST"] == "1" {
            let ctx = container.mainContext
            if (try? ctx.fetchCount(FetchDescriptor<UserProfile>())) == 0 {
                ctx.insert(UserProfile(name: "Alex"))
                try? ctx.save()
            }
            KeychainStore.setAccountRegistered()
            auth.forceUnlock()
        }
        #endif
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(auth)
        }
        .modelContainer(container)
    }
}
