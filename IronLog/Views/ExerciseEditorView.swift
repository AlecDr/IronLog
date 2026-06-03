import SwiftUI
import SwiftData

/// Edit a single exercise's fields.
struct ExerciseEditorView: View {
    @Environment(\.dismiss) private var dismiss
    @Bindable var exercise: Exercise

    var body: some View {
        NavigationStack {
            Form {
                Section("Exercise") {
                    TextField("Name", text: $exercise.name)
                    TextField("Muscle group", text: $exercise.muscleGroup)
                }

                Section("Targets") {
                    Stepper("Sets: \(exercise.targetSets)", value: $exercise.targetSets, in: 1...10)
                    TextField("Reps (e.g. 8–12)", text: $exercise.targetReps)
                    Stepper("Rest: \(exercise.restSeconds)s", value: $exercise.restSeconds, in: 0...300, step: 15)
                }

                Section("Notes") {
                    TextField("Notes (optional)", text: $exercise.notes, axis: .vertical)
                }
            }
            .navigationTitle("Exercise")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                        .disabled(exercise.name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}
