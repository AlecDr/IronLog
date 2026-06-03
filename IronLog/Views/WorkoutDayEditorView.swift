import SwiftUI
import SwiftData

/// Edit a single training day: its name/focus and its exercises.
struct WorkoutDayEditorView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    @Bindable var day: WorkoutDay

    @State private var editingExercise: Exercise?

    var body: some View {
        NavigationStack {
            Form {
                Section("Day") {
                    TextField("Day name (e.g. Push A)", text: $day.name)
                    TextField("Focus (e.g. Chest & Triceps)", text: $day.focus)
                }

                Section("Exercises") {
                    ForEach(day.orderedExercises) { exercise in
                        Button {
                            editingExercise = exercise
                        } label: {
                            ExerciseRow(exercise: exercise)
                        }
                        .buttonStyle(.plain)
                    }
                    .onDelete(perform: deleteExercises)

                    Button {
                        addExercise()
                    } label: {
                        Label("Add Exercise", systemImage: "plus.circle.fill")
                    }
                }
            }
            .navigationTitle("Edit Day")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { done() }
                }
            }
            .sheet(item: $editingExercise) { exercise in
                ExerciseEditorView(exercise: exercise)
            }
        }
    }

    private func addExercise() {
        let exercise = Exercise(name: "", order: day.exercises.count)
        exercise.day = day
        day.exercises.append(exercise)
        context.insert(exercise)
        editingExercise = exercise
    }

    private func deleteExercises(_ offsets: IndexSet) {
        let ordered = day.orderedExercises
        for index in offsets {
            let exercise = ordered[index]
            day.exercises.removeAll { $0 === exercise }
            context.delete(exercise)
        }
        reindex()
    }

    private func reindex() {
        for (index, exercise) in day.orderedExercises.enumerated() {
            exercise.order = index
        }
    }

    private func done() {
        // Drop any exercises left unnamed.
        for exercise in day.exercises where exercise.name.trimmingCharacters(in: .whitespaces).isEmpty {
            day.exercises.removeAll { $0 === exercise }
            context.delete(exercise)
        }
        reindex()
        try? context.save()
        dismiss()
    }
}
