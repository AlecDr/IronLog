import Foundation
import SwiftData

/// A single exercise within a `Workout`.
@Model
final class Exercise {
    var id: UUID
    var name: String
    var muscleGroup: String
    var targetSets: Int
    /// Free-form rep target, e.g. "8–12" or "5".
    var targetReps: String
    var restSeconds: Int
    var order: Int
    var notes: String
    /// Links to an `ExerciseCatalog` guide for localized name + how-to. Nil for
    /// free-text custom exercises.
    var guideKey: String?

    var day: WorkoutDay?

    init(
        id: UUID = UUID(),
        name: String,
        muscleGroup: String = "",
        targetSets: Int = 3,
        targetReps: String = "8–12",
        restSeconds: Int = 90,
        order: Int = 0,
        notes: String = "",
        guideKey: String? = nil
    ) {
        self.guideKey = guideKey
        self.id = id
        self.name = name
        self.muscleGroup = muscleGroup
        self.targetSets = targetSets
        self.targetReps = targetReps
        self.restSeconds = restSeconds
        self.order = order
        self.notes = notes
    }

    /// e.g. "3 × 8–12" for compact display.
    var setsRepsLabel: String {
        "\(targetSets) × \(targetReps)"
    }
}
