import SwiftUI
import SwiftData

/// Edit a single training day: its name/focus and its exercises. Exercises can
/// be picked from the localized library (with a how-to guide) or added free-form.
struct WorkoutDayEditorView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @Environment(LocalizationManager.self) private var loc

    @Bindable var day: WorkoutDay

    @State private var editingExercise: Exercise?
    @State private var showingPicker = false

    var body: some View {
        NavigationStack {
            Form {
                Section(loc.t(.exerciseSection)) {
                    TextField(loc.t(.dayNamePh), text: $day.name)
                    TextField(loc.t(.focusPh), text: $day.focus)
                }

                Section(loc.t(.exercisesSection)) {
                    ForEach(day.orderedExercises) { exercise in
                        Button {
                            editingExercise = exercise
                        } label: {
                            ExerciseRow(exercise: ContentBuilder.exerciseRowVM(exercise, loc))
                        }
                        .buttonStyle(.plain)
                    }
                    .onDelete(perform: deleteExercises)

                    Menu {
                        Button {
                            showingPicker = true
                        } label: {
                            Label(loc.t(.chooseFromLibrary), systemImage: "books.vertical")
                        }
                        Button {
                            addCustomExercise()
                        } label: {
                            Label(loc.t(.customExercise), systemImage: "square.and.pencil")
                        }
                    } label: {
                        Label(loc.t(.addExercise), systemImage: "plus.circle.fill")
                    }
                }
            }
            .navigationTitle(loc.t(.editDayTitle))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(loc.t(.done)) { done() }
                }
            }
            .sheet(item: $editingExercise) { ExerciseEditorView(exercise: $0) }
            .sheet(isPresented: $showingPicker) {
                GuidePickerView { guide in addFromGuide(guide) }
            }
        }
    }

    private func addFromGuide(_ guide: ExerciseGuide) {
        let exercise = Exercise(
            name: loc.pick(guide.name),
            muscleGroup: loc.pick(guide.muscle),
            order: day.exercises.count,
            guideKey: guide.key
        )
        exercise.day = day
        day.exercises.append(exercise)
        context.insert(exercise)
        editingExercise = exercise
    }

    private func addCustomExercise() {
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
        for (index, exercise) in day.orderedExercises.enumerated() { exercise.order = index }
    }

    private func done() {
        for exercise in day.exercises where exercise.name.trimmingCharacters(in: .whitespaces).isEmpty {
            day.exercises.removeAll { $0 === exercise }
            context.delete(exercise)
        }
        reindex()
        try? context.save()
        dismiss()
    }
}
