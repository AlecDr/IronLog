import SwiftUI

/// Shows the exercises within a single training day. Tap an exercise for its
/// how-to guide.
struct WorkoutDayDetailView: View {
    @Environment(LocalizationManager.self) private var loc
    let day: DayVM

    var body: some View {
        List {
            if !day.focus.isEmpty {
                Section { Text(day.focus).foregroundStyle(.secondary) }
            }
            Section(loc.t(.exercisesSection)) {
                ForEach(day.exercises) { exercise in
                    NavigationLink(value: exercise) { ExerciseRow(exercise: exercise) }
                }
            }
        }
        .navigationTitle(day.name)
        .navigationBarTitleDisplayMode(.large)
    }
}

struct ExerciseRow: View {
    let exercise: ExerciseVM

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(exercise.name).font(.body.weight(.medium))
            HStack(spacing: 8) {
                Text(exercise.setsRepsLabel)
                if !exercise.muscleGroup.isEmpty {
                    Text("·")
                    Text(exercise.muscleGroup)
                }
                Text("·")
                Text("\(exercise.rest)s")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 2)
    }
}
