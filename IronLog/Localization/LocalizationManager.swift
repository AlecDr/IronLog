import Foundation
import SwiftUI

/// Holds the active language and resolves UI strings. Reading `language` in a
/// view body makes that view re-render when the language changes — so switching
/// is instant, no app restart.
@MainActor
@Observable
final class LocalizationManager {
    private static let overrideKey = "app_language_override"

    var language: AppLanguage {
        didSet {
            UserDefaults.standard.set(language.rawValue, forKey: Self.overrideKey)
        }
    }

    init() {
        if let saved = UserDefaults.standard.string(forKey: Self.overrideKey),
           let lang = AppLanguage(rawValue: saved) {
            language = lang
        } else {
            language = AppLanguage.deviceDefault
        }
    }

    /// Looks up a UI string for the current language (falls back to English).
    func t(_ key: UIStringKey) -> String {
        UIStrings.table[key]?[language]
            ?? UIStrings.table[key]?[.en]
            ?? key.rawValue
    }

    /// Picks the right value from a per-language dictionary (English fallback).
    func pick(_ values: [AppLanguage: String]) -> String {
        values[language] ?? values[.en] ?? ""
    }

    /// Picks the right array from a per-language dictionary (English fallback).
    func pick(_ values: [AppLanguage: [String]]) -> [String] {
        values[language] ?? values[.en] ?? []
    }
}
