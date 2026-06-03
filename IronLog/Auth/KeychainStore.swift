import Foundation
import Security

/// Tiny Keychain wrapper used to persist a single "an account was registered"
/// flag. We don't store passwords — Face ID / device passcode is the gate.
enum KeychainStore {
    private static let service = "com.ironlog.app"
    private static let account = "account-registered"

    /// True if an account has been registered on this device.
    static var hasAccount: Bool {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: false
        ]
        return SecItemCopyMatching(query as CFDictionary, nil) == errSecSuccess
    }

    /// Marks that an account exists.
    static func setAccountRegistered() {
        // Remove any existing item first so add doesn't fail with duplicate.
        clear()
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecValueData as String: Data("1".utf8)
        ]
        SecItemAdd(query as CFDictionary, nil)
    }

    /// Removes the account flag (used by "Reset app").
    static func clear() {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]
        SecItemDelete(query as CFDictionary)
    }
}
