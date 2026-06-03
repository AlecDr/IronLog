import SwiftUI
import SwiftData

/// Lists the user's custom programs (SwiftData) and the bundled library
/// programs (catalog), all localized to the current language.
struct ProgramListView: View {
    @Environment(\.modelContext) private var context
    @Environment(LocalizationManager.self) private var loc
    @Query(sort: \Program.createdAt, order: .reverse) private var allCustom: [Program]

    @State private var newProgram: Program?

    private var customPrograms: [Program] { allCustom.filter(\.isCustom) }

    var body: some View {
        NavigationStack {
            List {
                if !customPrograms.isEmpty {
                    Section(loc.t(.myPrograms)) {
                        ForEach(customPrograms.map { ContentBuilder.vm($0, loc) }) { vm in
                            NavigationLink(value: vm) { ProgramRow(program: vm) }
                        }
                        .onDelete(perform: deleteCustom)
                    }
                }

                Section(loc.t(.library)) {
                    ForEach(ContentBuilder.libraryPrograms(loc)) { vm in
                        NavigationLink(value: vm) { ProgramRow(program: vm) }
                    }
                }
            }
            .navigationTitle(loc.t(.tabPrograms))
            .navigationDestination(for: ProgramVM.self) { ProgramDetailView(program: $0) }
            .navigationDestination(for: DayVM.self) { WorkoutDayDetailView(day: $0) }
            .navigationDestination(for: ExerciseVM.self) { ExerciseHowToView(exercise: $0) }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        createProgram()
                    } label: {
                        Label(loc.t(.newProgram), systemImage: "plus")
                    }
                }
            }
            .sheet(item: $newProgram) { ProgramEditorView(program: $0, isNew: true) }
        }
    }

    private func createProgram() {
        let program = Program(name: "", isCustom: true)
        context.insert(program)
        newProgram = program
    }

    private func deleteCustom(_ offsets: IndexSet) {
        for index in offsets {
            context.delete(customPrograms[index])
        }
        try? context.save()
    }
}

struct ProgramRow: View {
    @Environment(LocalizationManager.self) private var loc
    let program: ProgramVM

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(program.name).font(.headline)
            HStack(spacing: 8) {
                Text(program.goalLabel)
                Text("·")
                Text("\(program.dayCount) \(loc.t(.daysWeek))")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 2)
    }
}
