import Foundation
import SwiftUI

/// Lightweight, device-wide display preferences (persisted in UserDefaults).
@MainActor
@Observable
final class AppSettings {
    private static let animatedKey = "animated_demos"

    /// When true, exercise demos crossfade between the start & finish photos;
    /// when false, they're shown as a static side-by-side pair.
    var animatedDemos: Bool {
        didSet { UserDefaults.standard.set(animatedDemos, forKey: Self.animatedKey) }
    }

    init() {
        animatedDemos = UserDefaults.standard.object(forKey: Self.animatedKey) as? Bool ?? true
    }
}
