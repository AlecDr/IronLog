import Foundation
import SwiftData

/// A training program: a multi-day split (e.g. Push/Pull/Legs). Seeded programs
/// have `isCustom == false` (read-only); user-created ones are fully editable.
@Model
final class Program {
    var id: UUID
    var name: String
    var summary: String
    /// The training goal — see `ProgramGoal`.
    var goal: String
    var isCustom: Bool
    var createdAt: Date

    @Relationship(deleteRule: .cascade, inverse: \WorkoutDay.program)
    var days: [WorkoutDay]

    init(
        id: UUID = UUID(),
        name: String,
        summary: String = "",
        goal: String = ProgramGoal.general.rawValue,
        isCustom: Bool = true,
        createdAt: Date = .now,
        days: [WorkoutDay] = []
    ) {
        self.id = id
        self.name = name
        self.summary = summary
        self.goal = goal
        self.isCustom = isCustom
        self.createdAt = createdAt
        self.days = days
    }

    /// Training days in display order.
    var orderedDays: [WorkoutDay] {
        days.sorted { $0.order < $1.order }
    }

    /// Number of training days in the split.
    var daysPerWeek: Int { days.count }
}

enum ProgramGoal: String, CaseIterable, Identifiable {
    case strength = "Strength"
    case hypertrophy = "Hypertrophy"
    case general = "General Fitness"
    case endurance = "Endurance"
    case beginner = "Beginner"

    var id: String { rawValue }

    /// The UI string key for this goal's localized label.
    var stringKey: UIStringKey {
        switch self {
        case .strength: return .goalStrength
        case .hypertrophy: return .goalHypertrophy
        case .general: return .goalGeneral
        case .endurance: return .goalEndurance
        case .beginner: return .goalBeginner
        }
    }
}
