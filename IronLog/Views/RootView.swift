import SwiftUI

/// Routes between registration, the Face ID lock screen, and the main app
/// based on `AuthManager` state.
struct RootView: View {
    @Environment(AuthManager.self) private var auth
    @Environment(LocalizationManager.self) private var loc

    var body: some View {
        switch auth.state {
        case .needsRegistration:
            RegistrationView()
        case .locked:
            LockView()
        case .unlocked:
            #if DEBUG
            if let key = ProcessInfo.processInfo.environment["IRONLOG_HOWTO"],
               let guide = ExerciseCatalog.guide(key) {
                NavigationStack {
                    ExerciseHowToView(exercise: debugVM(for: guide))
                }
            } else {
                MainTabView()
            }
            #else
            MainTabView()
            #endif
        }
    }

    #if DEBUG
    /// Builds a how-to view-model for a guide key (verification scaffolding only).
    private func debugVM(for guide: ExerciseGuide) -> ExerciseVM {
        ExerciseVM(
            id: "debug:\(guide.key)", name: loc.pick(guide.name),
            muscleGroup: loc.pick(guide.muscle),
            sets: 4, reps: "6–8", rest: 120, notes: "", guideKey: guide.key
        )
    }
    #endif
}
