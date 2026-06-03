import Foundation

/// The languages the app supports.
enum AppLanguage: String, CaseIterable, Identifiable {
    case en
    case es
    case ptBR = "pt-BR"

    var id: String { rawValue }

    /// Name shown in the language picker, in the language itself.
    var displayName: String {
        switch self {
        case .en: return "English"
        case .es: return "Español"
        case .ptBR: return "Português (BR)"
        }
    }

    /// Best-effort match for the device's preferred language.
    static var deviceDefault: AppLanguage {
        let preferred = Locale.preferredLanguages.first?.lowercased() ?? "en"
        if preferred.hasPrefix("pt") { return .ptBR }
        if preferred.hasPrefix("es") { return .es }
        return .en
    }
}
