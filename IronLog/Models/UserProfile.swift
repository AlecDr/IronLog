import Foundation
import SwiftData

/// The single local account/profile for the app. There is only ever one.
@Model
final class UserProfile {
    var name: String
    var createdAt: Date
    var usesMetric: Bool

    init(name: String, usesMetric: Bool = false, createdAt: Date = .now) {
        self.name = name
        self.usesMetric = usesMetric
        self.createdAt = createdAt
    }
}
