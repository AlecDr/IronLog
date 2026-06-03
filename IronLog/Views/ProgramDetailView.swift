import SwiftUI
import SwiftData

/// Shows a program's training days. Custom programs can be edited; library
/// programs are read-only but can be duplicated into an editable copy.
struct ProgramDetailView: View {
    @Environment(\.modelContext) private var context
    @Environment(LocalizationManager.self) private var loc
    let program: ProgramVM

    @State private var editing: Program?

    var body: some View {
        List {
            if !program.summary.isEmpty {
                Section { Text(program.summary).foregroundStyle(.secondary) }
            }
            Section(loc.t(.trainingDays)) {
                ForEach(program.days) { day in
                    NavigationLink(value: day) { DayRow(day: day) }
                }
            }
        }
        .navigationTitle(program.name)
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                if program.isCustom {
                    Button(loc.t(.edit)) { editing = fetchCustom() }
                } else {
                    Button {
                        if let key = program.catalogKey {
                            editing = ContentBuilder.makeCustomCopy(of: key, loc, context: context)
                        }
                    } label: {
                        Label(loc.t(.duplicate), systemImage: "plus.square.on.square")
                    }
                }
            }
        }
        .sheet(item: $editing) { target in
            // A duplicated (library) program is freshly inserted → treat as new.
            ProgramEditorView(program: target, isNew: !program.isCustom)
        }
    }

    private func fetchCustom() -> Program? {
        guard let pid = program.customPID else { return nil }
        return context.model(for: pid) as? Program
    }
}

struct DayRow: View {
    @Environment(LocalizationManager.self) private var loc
    let day: DayVM

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(day.name).font(.headline)
            HStack(spacing: 8) {
                if !day.focus.isEmpty {
                    Text(day.focus)
                    Text("·")
                }
                Text("\(day.exercises.count) \(loc.t(.exercisesWord))")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 2)
    }
}
