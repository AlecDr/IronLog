import SwiftUI

/// Loads a bundled exercise photo by resource name (e.g. "bench_press_0").
enum GuideImageLoader {
    static func uiImage(_ name: String) -> UIImage? {
        if let url = Bundle.main.url(forResource: name, withExtension: "jpg") {
            return UIImage(contentsOfFile: url.path)
        }
        return UIImage(named: name)
    }
}

/// Read-only how-to screen for an exercise: start/finish photos, localized
/// step-by-step instructions, and the prescribed sets/reps/rest.
struct ExerciseHowToView: View {
    @Environment(LocalizationManager.self) private var loc
    @Environment(AppSettings.self) private var settings
    let exercise: ExerciseVM

    private var guide: ExerciseGuide? {
        exercise.guideKey.flatMap { ExerciseCatalog.guide($0) }
    }

    var body: some View {
        List {
            if let guide {
                Section {
                    if settings.animatedDemos {
                        AnimatedDemo(imageNames: guide.imageNames)
                            .listRowInsets(EdgeInsets())
                    } else {
                        GuidePhotos(imageNames: guide.imageNames)
                            .listRowInsets(EdgeInsets())
                    }
                }
                Section(loc.t(.stepsSection)) {
                    let steps = loc.pick(guide.instructions)
                    ForEach(Array(steps.enumerated()), id: \.offset) { index, step in
                        HStack(alignment: .top, spacing: 10) {
                            Text("\(index + 1)")
                                .font(.subheadline.bold())
                                .foregroundStyle(.tint)
                                .frame(width: 20, alignment: .trailing)
                            Text(step)
                        }
                        .padding(.vertical, 2)
                    }
                }
            } else {
                Section {
                    Text(loc.t(.noGuide)).foregroundStyle(.secondary)
                }
            }

            Section {
                if !exercise.muscleGroup.isEmpty {
                    LabeledContent(loc.t(.targetMuscle), value: exercise.muscleGroup)
                }
                LabeledContent(loc.t(.setsLabel), value: "\(exercise.sets)")
                LabeledContent(loc.t(.repsLabel), value: exercise.reps)
                LabeledContent(loc.t(.restLabel), value: "\(exercise.rest)s")
            }

            if !exercise.notes.isEmpty {
                Section(loc.t(.notesSection)) { Text(exercise.notes) }
            }
        }
        .navigationTitle(exercise.name)
        .navigationBarTitleDisplayMode(.large)
    }
}

/// A looping demonstration that crossfades between the start and finish photos.
private struct AnimatedDemo: View {
    @Environment(LocalizationManager.self) private var loc
    let imageNames: [String]

    @State private var showFinish = false

    private var images: [UIImage] {
        imageNames.compactMap { GuideImageLoader.uiImage($0) }
    }

    var body: some View {
        VStack(spacing: 6) {
            ZStack {
                if let start = images.first {
                    Image(uiImage: start)
                        .resizable().aspectRatio(contentMode: .fill)
                }
                if images.count > 1 {
                    Image(uiImage: images[1])
                        .resizable().aspectRatio(contentMode: .fill)
                        .opacity(showFinish ? 1 : 0)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 230)
            .clipped()
            .overlay(alignment: .topTrailing) {
                Label(loc.t(.demonstration), systemImage: "play.circle.fill")
                    .font(.caption2.weight(.semibold))
                    .padding(.horizontal, 8).padding(.vertical, 4)
                    .background(.ultraThinMaterial, in: Capsule())
                    .padding(8)
            }

            Text(loc.t(.demonstration))
                .font(.caption).foregroundStyle(.secondary)
                .padding(.bottom, 6)
        }
        .onAppear {
            guard images.count > 1 else { return }
            withAnimation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true)) {
                showFinish = true
            }
        }
    }
}

/// Start/finish photo pair with localized captions.
private struct GuidePhotos: View {
    @Environment(LocalizationManager.self) private var loc
    let imageNames: [String]

    var body: some View {
        HStack(spacing: 1) {
            photo(imageNames.first, caption: loc.t(.startPosition))
            if imageNames.count > 1 {
                photo(imageNames[1], caption: loc.t(.finishPosition))
            }
        }
    }

    @ViewBuilder
    private func photo(_ name: String?, caption: String) -> some View {
        VStack(spacing: 6) {
            if let name, let image = GuideImageLoader.uiImage(name) {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(maxWidth: .infinity)
                    .frame(height: 150)
                    .clipped()
            } else {
                Rectangle().fill(.quaternary).frame(height: 150)
                    .overlay(Image(systemName: "photo").foregroundStyle(.secondary))
            }
            Text(caption)
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.bottom, 6)
        }
    }
}
