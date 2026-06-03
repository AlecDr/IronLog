import SwiftUI
import SwiftData

/// Create or edit a custom program: its details and its training days.
struct ProgramEditorView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @Environment(LocalizationManager.self) private var loc

    @Bindable var program: Program
    let isNew: Bool

    @State private var editingDay: WorkoutDay?

    private var canSave: Bool {
        !program.name.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section(loc.t(.details)) {
                    TextField(loc.t(.programNamePh), text: $program.name)
                    TextField(loc.t(.summaryPh), text: $program.summary, axis: .vertical)
                    Picker(loc.t(.goal), selection: $program.goal) {
                        ForEach(ProgramGoal.allCases) { goal in
                            Text(loc.t(goal.stringKey)).tag(goal.rawValue)
                        }
                    }
                }

                Section(loc.t(.trainingDays)) {
                    ForEach(program.orderedDays) { day in
                        Button {
                            editingDay = day
                        } label: {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(day.name.isEmpty ? loc.t(.untitledDay) : day.name)
                                        .foregroundStyle(.primary)
                                    Text("\(day.exercises.count) \(loc.t(.exercisesWord))")
                                        .font(.caption).foregroundStyle(.secondary)
                                }
                                Spacer()
                                Image(systemName: "chevron.right").font(.caption).foregroundStyle(.tertiary)
                            }
                        }
                    }
                    .onDelete(perform: deleteDays)

                    Button {
                        addDay()
                    } label: {
                        Label(loc.t(.addDay), systemImage: "plus.circle.fill")
                    }
                }
            }
            .navigationTitle(isNew ? loc.t(.newProgramTitle) : loc.t(.editProgramTitle))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(loc.t(.cancel), role: .cancel) { cancel() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(loc.t(.save)) { save() }.disabled(!canSave)
                }
            }
            .sheet(item: $editingDay) { WorkoutDayEditorView(day: $0) }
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
        for (index, day) in program.orderedDays.enumerated() { day.order = index }
    }

    private func save() {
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
        if isNew { context.delete(program) }
        try? context.save()
        dismiss()
    }
}
