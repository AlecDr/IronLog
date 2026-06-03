import SwiftUI
import SwiftData

/// Lists programs split into "My Programs" (custom) and "Library" (seeded).
struct ProgramListView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Program.createdAt, order: .reverse) private var programs: [Program]

    @State private var newProgram: Program?

    private var customPrograms: [Program] { programs.filter(\.isCustom) }
    private var libraryPrograms: [Program] { programs.filter { !$0.isCustom } }

    var body: some View {
        NavigationStack {
            List {
                if !customPrograms.isEmpty {
                    Section("My Programs") {
                        ForEach(customPrograms) { program in
                            NavigationLink(value: program) {
                                ProgramRow(program: program)
                            }
                        }
                        .onDelete { delete($0, from: customPrograms) }
                    }
                }

                Section("Library") {
                    ForEach(libraryPrograms) { program in
                        NavigationLink(value: program) {
                            ProgramRow(program: program)
                        }
                    }
                }
            }
            .navigationTitle("Programs")
            .navigationDestination(for: Program.self) { program in
                ProgramDetailView(program: program)
            }
            .navigationDestination(for: WorkoutDay.self) { day in
                WorkoutDayDetailView(day: day, isEditable: day.program?.isCustom ?? false)
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        createProgram()
                    } label: {
                        Label("New Program", systemImage: "plus")
                    }
                }
            }
            .sheet(item: $newProgram) { program in
                ProgramEditorView(program: program, isNew: true)
            }
        }
    }

    private func createProgram() {
        let program = Program(name: "", isCustom: true)
        context.insert(program)
        newProgram = program
    }

    private func delete(_ offsets: IndexSet, from list: [Program]) {
        for index in offsets {
            context.delete(list[index])
        }
        try? context.save()
    }
}

private struct ProgramRow: View {
    let program: Program

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(program.name)
                .font(.headline)
            HStack(spacing: 8) {
                Text(program.goal)
                Text("·")
                Text("\(program.daysPerWeek) days/week")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 2)
    }
}
