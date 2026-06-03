import SwiftUI
import SwiftData

/// Shows the exercises within a single training day.
struct WorkoutDayDetailView: View {
    @Bindable var day: WorkoutDay
    /// Whether this day belongs to an editable (custom) program.
    let isEditable: Bool

    @State private var isEditing = false

    var body: some View {
        List {
            if !day.focus.isEmpty {
                Section {
                    Text(day.focus)
                        .foregroundStyle(.secondary)
                }
            }

            Section("Exercises") {
                ForEach(day.orderedExercises) { exercise in
                    ExerciseRow(exercise: exercise)
                }
            }
        }
        .navigationTitle(day.name)
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            if isEditable {
                ToolbarItem(placement: .primaryAction) {
                    Button("Edit") { isEditing = true }
                }
            }
        }
        .sheet(isPresented: $isEditing) {
            WorkoutDayEditorView(day: day)
        }
    }
}

struct ExerciseRow: View {
    let exercise: Exercise

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(exercise.name)
                .font(.body.weight(.medium))
            HStack(spacing: 8) {
                Text(exercise.setsRepsLabel)
                if !exercise.muscleGroup.isEmpty {
                    Text("·")
                    Text(exercise.muscleGroup)
                }
                Text("·")
                Text("\(exercise.restSeconds)s rest")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
            if !exercise.notes.isEmpty {
                Text(exercise.notes)
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(.vertical, 2)
    }
}
