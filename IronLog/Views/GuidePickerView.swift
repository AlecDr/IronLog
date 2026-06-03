import SwiftUI

/// A searchable list of all library exercises (localized) for adding to a day.
struct GuidePickerView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(LocalizationManager.self) private var loc
    let onPick: (ExerciseGuide) -> Void

    @State private var search = ""

    private var results: [ExerciseGuide] {
        let all = ExerciseCatalog.allSorted
        guard !search.isEmpty else { return all }
        return all.filter { loc.pick($0.name).localizedCaseInsensitiveContains(search) }
    }

    var body: some View {
        NavigationStack {
            List(results, id: \.key) { guide in
                Button {
                    onPick(guide)
                    dismiss()
                } label: {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(loc.pick(guide.name)).foregroundStyle(.primary)
                        Text(loc.pick(guide.muscle)).font(.caption).foregroundStyle(.secondary)
                    }
                }
            }
            .searchable(text: $search)
            .navigationTitle(loc.t(.chooseFromLibrary))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(loc.t(.cancel)) { dismiss() }
                }
            }
        }
    }
}
