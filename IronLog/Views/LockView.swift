import SwiftUI

/// Shown when an account exists but the app is locked. Auto-prompts Face ID.
struct LockView: View {
    @Environment(AuthManager.self) private var auth
    @Environment(LocalizationManager.self) private var loc

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            Image(systemName: "lock.shield.fill")
                .font(.system(size: 64))
                .foregroundStyle(.tint)
            Text(loc.t(.lockedTitle))
                .font(.title2.bold())
            if let error = auth.lastError {
                Text(error)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            Spacer()
            Button {
                Task { await auth.authenticate() }
            } label: {
                Label(loc.t(.unlockFaceID), systemImage: "faceid")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding()
        }
        .task {
            await auth.authenticate()
        }
    }
}
