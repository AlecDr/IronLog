import SwiftUI
import SwiftData

/// Shows a program's training days. Custom programs can be edited; library
/// programs are read-only but can be duplicated into an editable copy.
struct ProgramDetailView: View {
    @Environment(\.modelContext) private var context
    @Bindable var program: Program

    @State private var editingProgram: Program?

    var body: some View {
        List {
            if !program.summary.isEmpty {
                Section {
                    Text(program.summary)
                        .foregroundStyle(.secondary)
                }
            }

            Section("Training Days") {
                ForEach(program.orderedDays) { day in
                    NavigationLink(value: day) {
                        DayRow(day: day)
                    }
                }
            }
        }
        .navigationTitle(program.name)
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                if program.isCustom {
                    Button("Edit") { editingProgram = program }
                } else {
                    Button {
                        editingProgram = duplicate()
                    } label: {
                        Label("Duplicate", systemImage: "plus.square.on.square")
                    }
                }
            }
        }
        .sheet(item: $editingProgram) { target in
            ProgramEditorView(program: target, isNew: target !== program)
        }
    }

    /// Clones a library program (with all days & exercises) into an editable copy.
    private func duplicate() -> Program {
        let copy = Program(
            name: "\(program.name) (Copy)",
            summary: program.summary,
            goal: program.goal,
            isCustom: true
        )
        copy.days = program.orderedDays.map { srcDay in
            let day = WorkoutDay(name: srcDay.name, focus: srcDay.focus, order: srcDay.order)
            day.exercises = srcDay.orderedExercises.map { src in
                Exercise(
                    name: src.name,
                    muscleGroup: src.muscleGroup,
                    targetSets: src.targetSets,
                    targetReps: src.targetReps,
                    restSeconds: src.restSeconds,
                    order: src.order,
                    notes: src.notes
                )
            }
            return day
        }
        context.insert(copy)
        try? context.save()
        return copy
    }
}

private struct DayRow: View {
    let day: WorkoutDay

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(day.name)
                .font(.headline)
            HStack(spacing: 8) {
                if !day.focus.isEmpty {
                    Text(day.focus)
                    Text("·")
                }
                Text("\(day.exercises.count) exercises")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 2)
    }
}
