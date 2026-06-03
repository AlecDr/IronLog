import Foundation
import SwiftData

/// A single training day within a `Program` (e.g. "Push A").
@Model
final class WorkoutDay {
    var id: UUID
    var name: String
    /// Short description of the day's focus, e.g. "Chest & Triceps".
    var focus: String
    var order: Int

    @Relationship(deleteRule: .cascade, inverse: \Exercise.day)
    var exercises: [Exercise]

    var program: Program?

    init(
        id: UUID = UUID(),
        name: String,
        focus: String = "",
        order: Int = 0,
        exercises: [Exercise] = []
    ) {
        self.id = id
        self.name = name
        self.focus = focus
        self.order = order
        self.exercises = exercises
    }

    /// Exercises in display order.
    var orderedExercises: [Exercise] {
        exercises.sorted { $0.order < $1.order }
    }
}
