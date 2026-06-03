import SwiftUI
import SwiftData

/// Edit a single exercise's targets. Library-linked exercises show their
/// localized name as a header; free-form ones expose name + muscle fields.
struct ExerciseEditorView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(LocalizationManager.self) private var loc
    @Bindable var exercise: Exercise

    private var guide: ExerciseGuide? {
        exercise.guideKey.flatMap { ExerciseCatalog.guide($0) }
    }

    private var canSave: Bool {
        guide != nil || !exercise.name.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                if let guide {
                    Section {
                        Text(loc.pick(guide.name)).font(.headline)
                        if !loc.pick(guide.muscle).isEmpty {
                            Text(loc.pick(guide.muscle)).font(.caption).foregroundStyle(.secondary)
                        }
                    }
                } else {
                    Section(loc.t(.exerciseSection)) {
                        TextField(loc.t(.nameField), text: $exercise.name)
                        TextField(loc.t(.muscleGroupField), text: $exercise.muscleGroup)
                    }
                }

                Section(loc.t(.targets)) {
                    Stepper("\(loc.t(.setsStepper)): \(exercise.targetSets)",
                            value: $exercise.targetSets, in: 1...10)
                    TextField(loc.t(.repsPh), text: $exercise.targetReps)
                    Stepper("\(loc.t(.restStepper)): \(exercise.restSeconds)s",
                            value: $exercise.restSeconds, in: 0...300, step: 15)
                }

                Section(loc.t(.notesSection)) {
                    TextField(loc.t(.notesPh), text: $exercise.notes, axis: .vertical)
                }
            }
            .navigationTitle(loc.t(.exerciseSection))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(loc.t(.done)) { dismiss() }.disabled(!canSave)
                }
            }
        }
    }
}
