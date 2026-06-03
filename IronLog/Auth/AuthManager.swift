import Foundation
import LocalAuthentication
import SwiftUI

/// Drives the top-level navigation: register, lock (Face ID), or unlocked.
@MainActor
@Observable
final class AuthManager {
    enum State {
        case needsRegistration
        case locked
        case unlocked
    }

    private(set) var state: State
    var lastError: String?

    init() {
        state = KeychainStore.hasAccount ? .locked : .needsRegistration
    }

    /// Called after the profile is created during registration.
    func completeRegistration() {
        KeychainStore.setAccountRegistered()
        state = .unlocked
    }

    /// Prompts Face ID (falls back to device passcode). On success, unlocks.
    func authenticate() async {
        lastError = nil
        let context = LAContext()
        context.localizedFallbackTitle = "Use Passcode"

        var policyError: NSError?
        let policy: LAPolicy = .deviceOwnerAuthentication
        guard context.canEvaluatePolicy(policy, error: &policyError) else {
            // No biometrics/passcode available (e.g. unconfigured simulator):
            // don't lock the user out of their own local app.
            lastError = policyError?.localizedDescription
            state = .unlocked
            return
        }

        do {
            let success = try await context.evaluatePolicy(
                policy,
                localizedReason: "Unlock IronLog"
            )
            if success {
                state = .unlocked
            }
        } catch {
            lastError = error.localizedDescription
        }
    }

    /// Clears the account and returns to registration. Caller wipes SwiftData.
    func reset() {
        KeychainStore.clear()
        state = .needsRegistration
    }

    #if DEBUG
    /// Test-only: bypass the Face ID gate.
    func forceUnlock() { state = .unlocked }
    #endif

    /// Re-lock on next launch (used when scene goes background, optional).
    func lock() {
        if KeychainStore.hasAccount {
            state = .locked
        }
    }
}
