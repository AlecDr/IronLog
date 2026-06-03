import SwiftUI
import SwiftData

/// Create or edit a custom program: its details and its training days.
struct ProgramEditorView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    @Bindable var program: Program
    /// When true, cancelling deletes the program (it was freshly inserted).
    let isNew: Bool

    @State private var editingDay: WorkoutDay?

    private var canSave: Bool {
        !program.name.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Details") {
                    TextField("Program name", text: $program.name)
                    TextField("Summary (optional)", text: $program.summary, axis: .vertical)
                    Picker("Goal", selection: $program.goal) {
                        ForEach(ProgramGoal.allCases) { goal in
                            Text(goal.rawValue).tag(goal.rawValue)
                        }
                    }
                }

                Section("Training Days") {
                    ForEach(program.orderedDays) { day in
                        Button {
                            editingDay = day
                        } label: {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(day.name.isEmpty ? "Untitled Day" : day.name)
                                        .foregroundStyle(.primary)
                                    Text("\(day.exercises.count) exercises")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.caption)
                                    .foregroundStyle(.tertiary)
                            }
                        }
                    }
                    .onDelete(perform: deleteDays)

                    Button {
                        addDay()
                    } label: {
                        Label("Add Day", systemImage: "plus.circle.fill")
                    }
                }
            }
            .navigationTitle(isNew ? "New Program" : "Edit Program")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", role: .cancel) { cancel() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }.disabled(!canSave)
                }
            }
            .sheet(item: $editingDay) { day in
                WorkoutDayEditorView(day: day)
            }
        }
        .interactiveDismissDisabled()
    }

    private func addDay() {
        let day = WorkoutDay(name: "", order: program.days.count)
        day.program = program
        program.days.append(day)
        context.insert(day)
        editingDay = day
    }

    private func deleteDays(_ offsets: IndexSet) {
        let ordered = program.orderedDays
        for index in offsets {
            let day = ordered[index]
            program.days.removeAll { $0 === day }
            context.delete(day)
        }
        reindex()
    }

    private func reindex() {
        for (index, day) in program.orderedDays.enumerated() {
            day.order = index
        }
    }

    private func save() {
        // Drop any unnamed days left behind.
        for day in program.days where day.name.trimmingCharacters(in: .whitespaces).isEmpty {
            program.days.removeAll { $0 === day }
            context.delete(day)
        }
        reindex()
        program.name = program.name.trimmingCharacters(in: .whitespaces)
        try? context.save()
        dismiss()
    }

    private func cancel() {
        if isNew {
            context.delete(program) // cascades to days & exercises
        }
        try? context.save()
        dismiss()
    }
}
