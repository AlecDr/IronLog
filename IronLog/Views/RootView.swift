import SwiftUI

/// Routes between registration, the Face ID lock screen, and the main app
/// based on `AuthManager` state.
struct RootView: View {
    @Environment(AuthManager.self) private var auth

    var body: some View {
        switch auth.state {
        case .needsRegistration:
            RegistrationView()
        case .locked:
            LockView()
        case .unlocked:
            MainTabView()
        }
    }
}
