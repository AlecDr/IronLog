import Foundation
import SwiftData

/// Localized, display-ready snapshots used by the read-only detail screens.
/// They unify two sources: the bundled library catalog and the user's custom
/// programs in SwiftData.

struct ExerciseVM: Identifiable, Hashable {
    let id: String
    let name: String
    let muscleGroup: String
    let sets: Int
    let reps: String
    let rest: Int
    let notes: String
    let guideKey: String?

    var setsRepsLabel: String { "\(sets) × \(reps)" }
}

struct DayVM: Identifiable, Hashable {
    let id: String
    let name: String
    let focus: String
    let exercises: [ExerciseVM]
}

struct ProgramVM: Identifiable, Hashable {
    let id: String
    let name: String
    let summary: String
    let goalLabel: String
    let isCustom: Bool
    /// Library source key (for "Duplicate").
    let catalogKey: String?
    /// SwiftData identity (for "Edit"/"Delete").
    let customPID: PersistentIdentifier?
    let days: [DayVM]

    var dayCount: Int { days.count }
}

/// Builds localized view-models from the catalog and from SwiftData models.
@MainActor
enum ContentBuilder {
    // MARK: Library (bundled catalog)

    static func libraryPrograms(_ loc: LocalizationManager) -> [ProgramVM] {
        ProgramCatalog.programs.map { vm($0, loc) }
    }

    static func vm(_ p: CatalogProgram, _ loc: LocalizationManager) -> ProgramVM {
        ProgramVM(
            id: "lib:\(p.key)",
            name: loc.pick(p.name),
            summary: loc.pick(p.summary),
            goalLabel: loc.t(p.goal.stringKey),
            isCustom: false,
            catalogKey: p.key,
            customPID: nil,
            days: p.days.enumerated().map { i, d in dayVM(d, id: "lib:\(p.key):\(i)", loc) }
        )
    }

    private static func dayVM(_ d: CatalogDay, id: String, _ loc: LocalizationManager) -> DayVM {
        DayVM(
            id: id,
            name: loc.pick(d.name),
            focus: loc.pick(d.focus),
            exercises: d.exercises.enumerated().map { i, e in exVM(e, id: "\(id):\(i)", loc) }
        )
    }

    private static func exVM(_ e: CatalogExercise, id: String, _ loc: LocalizationManager) -> ExerciseVM {
        let guide = ExerciseCatalog.guide(e.guideKey)
        return ExerciseVM(
            id: id,
            name: guide.map { loc.pick($0.name) } ?? e.guideKey,
            muscleGroup: guide.map { loc.pick($0.muscle) } ?? "",
            sets: e.sets, reps: e.reps, rest: e.rest, notes: "",
            guideKey: e.guideKey
        )
    }

    // MARK: Custom (SwiftData)

    static func vm(_ p: Program, _ loc: LocalizationManager) -> ProgramVM {
        let goal = ProgramGoal(rawValue: p.goal) ?? .general
        return ProgramVM(
            id: "cust:\(p.id.uuidString)",
            name: p.name,
            summary: p.summary,
            goalLabel: loc.t(goal.stringKey),
            isCustom: true,
            catalogKey: nil,
            customPID: p.persistentModelID,
            days: p.orderedDays.map { dayVM($0, loc) }
        )
    }

    private static func dayVM(_ d: WorkoutDay, _ loc: LocalizationManager) -> DayVM {
        DayVM(
            id: "custd:\(d.id.uuidString)",
            name: d.name,
            focus: d.focus,
            exercises: d.orderedExercises.map { exVM($0, loc) }
        )
    }

    /// Public builder for a single custom exercise row (used by the day editor).
    static func exerciseRowVM(_ e: Exercise, _ loc: LocalizationManager) -> ExerciseVM {
        exVM(e, loc)
    }

    private static func exVM(_ e: Exercise, _ loc: LocalizationManager) -> ExerciseVM {
        // A custom exercise linked to a guide shows the localized name; otherwise
        // it shows whatever the user typed.
        let guide = e.guideKey.flatMap { ExerciseCatalog.guide($0) }
        return ExerciseVM(
            id: "custe:\(e.id.uuidString)",
            name: guide.map { loc.pick($0.name) } ?? e.name,
            muscleGroup: guide.map { loc.pick($0.muscle) } ?? e.muscleGroup,
            sets: e.targetSets, reps: e.targetReps, rest: e.restSeconds, notes: e.notes,
            guideKey: e.guideKey
        )
    }

    // MARK: Duplicating a library program into editable SwiftData

    /// Snapshots a catalog program into a new custom `Program` (in the current
    /// language) so the user can edit it.
    static func makeCustomCopy(of catalogKey: String, _ loc: LocalizationManager, context: ModelContext) -> Program? {
        guard let p = ProgramCatalog.program(catalogKey) else { return nil }
        let copy = Program(
            name: "\(loc.pick(p.name)) \(loc.t(.copySuffix))",
            summary: loc.pick(p.summary),
            goal: p.goal.rawValue,
            isCustom: true
        )
        copy.days = p.days.enumerated().map { dayIndex, d in
            let day = WorkoutDay(name: loc.pick(d.name), focus: loc.pick(d.focus), order: dayIndex)
            day.exercises = d.exercises.enumerated().map { exIndex, e in
                let guide = ExerciseCatalog.guide(e.guideKey)
                return Exercise(
                    name: guide.map { loc.pick($0.name) } ?? e.guideKey,
                    muscleGroup: guide.map { loc.pick($0.muscle) } ?? "",
                    targetSets: e.sets, targetReps: e.reps, restSeconds: e.rest,
                    order: exIndex, guideKey: e.guideKey
                )
            }
            return day
        }
        context.insert(copy)
        try? context.save()
        return copy
    }
}
