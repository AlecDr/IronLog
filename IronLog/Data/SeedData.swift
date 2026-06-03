import Foundation
import SwiftData

/// Inserts the prepopulated, read-only training programs on first launch.
enum SeedData {
    /// One exercise spec: name, muscle group, sets, reps, rest seconds.
    private typealias Ex = (String, String, Int, String, Int)
    /// One day spec: day name, focus, exercises.
    private typealias Day = (String, String, [Ex])

    /// Seeds the store if it contains no programs yet.
    @MainActor
    static func seedIfNeeded(context: ModelContext) {
        let existing = (try? context.fetchCount(FetchDescriptor<Program>())) ?? 0
        guard existing == 0 else { return }

        for program in starterPrograms() {
            context.insert(program)
        }
        try? context.save()
    }

    private static func starterPrograms() -> [Program] {
        [
            // 1 — Push / Pull / Legs (6 days)
            program(
                name: "Push Pull Legs",
                summary: "Classic 6-day hypertrophy split hitting each muscle twice a week.",
                goal: .hypertrophy,
                days: [
                    ("Push A", "Chest, Shoulders & Triceps", [
                        ("Bench Press", "Chest", 4, "6–8", 120),
                        ("Overhead Press", "Shoulders", 3, "8–10", 120),
                        ("Incline DB Press", "Chest", 3, "8–12", 90),
                        ("Lateral Raise", "Shoulders", 3, "12–15", 60),
                        ("Triceps Pushdown", "Triceps", 3, "10–15", 60)
                    ]),
                    ("Pull A", "Back & Biceps", [
                        ("Deadlift", "Back", 3, "5", 180),
                        ("Pull-Ups", "Back", 3, "6–10", 120),
                        ("Barbell Row", "Back", 3, "8–10", 90),
                        ("Face Pull", "Rear Delts", 3, "12–15", 60),
                        ("Barbell Curl", "Biceps", 3, "10–12", 60)
                    ]),
                    ("Legs A", "Quads, Hamstrings & Calves", [
                        ("Back Squat", "Quads", 4, "6–8", 150),
                        ("Romanian Deadlift", "Hamstrings", 3, "8–10", 120),
                        ("Leg Press", "Quads", 3, "10–12", 90),
                        ("Leg Curl", "Hamstrings", 3, "10–12", 60),
                        ("Calf Raise", "Calves", 4, "12–15", 45)
                    ]),
                    ("Push B", "Shoulders & Chest Focus", [
                        ("Overhead Press", "Shoulders", 4, "6–8", 120),
                        ("Incline Bench Press", "Chest", 3, "8–10", 120),
                        ("Dumbbell Press", "Chest", 3, "10–12", 90),
                        ("Cable Fly", "Chest", 3, "12–15", 60),
                        ("Overhead Triceps Ext.", "Triceps", 3, "10–12", 60)
                    ]),
                    ("Pull B", "Width & Arms", [
                        ("Lat Pulldown", "Back", 4, "8–10", 90),
                        ("Seated Cable Row", "Back", 3, "8–12", 90),
                        ("Single-Arm DB Row", "Back", 3, "10–12", 60),
                        ("Rear Delt Fly", "Rear Delts", 3, "12–15", 45),
                        ("Hammer Curl", "Biceps", 3, "10–12", 60)
                    ]),
                    ("Legs B", "Posterior Chain", [
                        ("Front Squat", "Quads", 4, "6–8", 150),
                        ("Hip Thrust", "Glutes", 3, "8–10", 120),
                        ("Bulgarian Split Squat", "Quads", 3, "10–12", 90),
                        ("Seated Leg Curl", "Hamstrings", 3, "12–15", 60),
                        ("Standing Calf Raise", "Calves", 4, "12–20", 45)
                    ])
                ]
            ),

            // 2 — Upper / Lower (4 days)
            program(
                name: "Upper / Lower",
                summary: "4-day split balancing strength and size across upper and lower body.",
                goal: .strength,
                days: [
                    ("Upper A", "Strength Focus", [
                        ("Bench Press", "Chest", 4, "5", 150),
                        ("Barbell Row", "Back", 4, "6–8", 120),
                        ("Overhead Press", "Shoulders", 3, "6–8", 120),
                        ("Pull-Ups", "Back", 3, "6–10", 90),
                        ("Barbell Curl", "Biceps", 3, "10–12", 60)
                    ]),
                    ("Lower A", "Strength Focus", [
                        ("Back Squat", "Quads", 4, "5", 180),
                        ("Romanian Deadlift", "Hamstrings", 3, "8–10", 120),
                        ("Leg Press", "Quads", 3, "10–12", 90),
                        ("Calf Raise", "Calves", 4, "12–15", 45),
                        ("Hanging Leg Raise", "Core", 3, "12–15", 60)
                    ]),
                    ("Upper B", "Hypertrophy Focus", [
                        ("Incline DB Press", "Chest", 4, "8–12", 90),
                        ("Lat Pulldown", "Back", 4, "10–12", 90),
                        ("Lateral Raise", "Shoulders", 3, "12–15", 60),
                        ("Cable Fly", "Chest", 3, "12–15", 60),
                        ("Triceps Pushdown", "Triceps", 3, "12–15", 60)
                    ]),
                    ("Lower B", "Hypertrophy Focus", [
                        ("Deadlift", "Back", 3, "5", 180),
                        ("Front Squat", "Quads", 3, "8–10", 120),
                        ("Walking Lunge", "Quads", 3, "12 / leg", 90),
                        ("Seated Leg Curl", "Hamstrings", 3, "12–15", 60),
                        ("Seated Calf Raise", "Calves", 4, "15–20", 45)
                    ])
                ]
            ),

            // 3 — Full Body 3× (3 days)
            program(
                name: "Full Body 3×",
                summary: "Hit everything three times a week — great for busy schedules.",
                goal: .general,
                days: [
                    ("Full Body A", "Squat Focus", [
                        ("Back Squat", "Quads", 3, "5", 150),
                        ("Bench Press", "Chest", 3, "5", 150),
                        ("Barbell Row", "Back", 3, "8–10", 90),
                        ("Plank", "Core", 3, "45s", 45)
                    ]),
                    ("Full Body B", "Hinge Focus", [
                        ("Deadlift", "Back", 3, "5", 180),
                        ("Overhead Press", "Shoulders", 3, "6–8", 120),
                        ("Lat Pulldown", "Back", 3, "10–12", 90),
                        ("Hanging Leg Raise", "Core", 3, "12–15", 60)
                    ]),
                    ("Full Body C", "Volume Day", [
                        ("Front Squat", "Quads", 3, "8–10", 120),
                        ("Incline DB Press", "Chest", 3, "10–12", 90),
                        ("Seated Cable Row", "Back", 3, "10–12", 90),
                        ("Dumbbell Curl", "Biceps", 3, "12–15", 60)
                    ])
                ]
            ),

            // 4 — Bro Split (5 days)
            program(
                name: "Bro Split",
                summary: "One muscle group per day, 5 days a week. High volume per session.",
                goal: .hypertrophy,
                days: [
                    ("Chest Day", "Chest", [
                        ("Bench Press", "Chest", 4, "8–10", 120),
                        ("Incline DB Press", "Chest", 4, "10–12", 90),
                        ("Cable Fly", "Chest", 3, "12–15", 60),
                        ("Dips", "Chest", 3, "8–12", 90),
                        ("Push-Up", "Chest", 3, "Failure", 60)
                    ]),
                    ("Back Day", "Back", [
                        ("Deadlift", "Back", 4, "6–8", 150),
                        ("Pull-Ups", "Back", 4, "8–10", 90),
                        ("Barbell Row", "Back", 3, "8–10", 90),
                        ("Lat Pulldown", "Back", 3, "10–12", 90),
                        ("Seated Cable Row", "Back", 3, "12–15", 60)
                    ]),
                    ("Leg Day", "Legs", [
                        ("Back Squat", "Quads", 4, "8–10", 150),
                        ("Leg Press", "Quads", 4, "10–12", 90),
                        ("Romanian Deadlift", "Hamstrings", 3, "10–12", 90),
                        ("Leg Curl", "Hamstrings", 3, "12–15", 60),
                        ("Calf Raise", "Calves", 4, "15–20", 45)
                    ]),
                    ("Shoulder Day", "Shoulders", [
                        ("Overhead Press", "Shoulders", 4, "8–10", 120),
                        ("Arnold Press", "Shoulders", 3, "10–12", 90),
                        ("Lateral Raise", "Shoulders", 4, "12–15", 60),
                        ("Rear Delt Fly", "Rear Delts", 3, "12–15", 45),
                        ("Shrugs", "Traps", 3, "12–15", 60)
                    ]),
                    ("Arm Day", "Biceps & Triceps", [
                        ("Barbell Curl", "Biceps", 4, "8–12", 60),
                        ("Close-Grip Bench", "Triceps", 4, "8–10", 90),
                        ("Hammer Curl", "Biceps", 3, "10–12", 60),
                        ("Triceps Pushdown", "Triceps", 3, "12–15", 60),
                        ("Concentration Curl", "Biceps", 3, "12–15", 45)
                    ])
                ]
            ),

            // 5 — Beginner Strength A/B (2 alternating days)
            program(
                name: "Beginner Strength A/B",
                summary: "Simple alternating barbell program for new lifters, 3×/week.",
                goal: .beginner,
                days: [
                    ("Workout A", "Squat & Press", [
                        ("Back Squat", "Quads", 3, "5", 150),
                        ("Bench Press", "Chest", 3, "5", 150),
                        ("Barbell Row", "Back", 3, "5", 120)
                    ]),
                    ("Workout B", "Squat & Pull", [
                        ("Back Squat", "Quads", 3, "5", 150),
                        ("Overhead Press", "Shoulders", 3, "5", 150),
                        ("Deadlift", "Back", 1, "5", 180)
                    ])
                ]
            ),

            // 6 — Home / Bodyweight (3 days, no equipment)
            program(
                name: "Home Bodyweight",
                summary: "No equipment needed — train anywhere, 3 days a week.",
                goal: .endurance,
                days: [
                    ("Push Day", "Upper Push & Core", [
                        ("Push-Up", "Chest", 4, "12–20", 60),
                        ("Pike Push-Up", "Shoulders", 3, "8–12", 60),
                        ("Dips (Chair)", "Triceps", 3, "10–15", 60),
                        ("Plank", "Core", 3, "45s", 45)
                    ]),
                    ("Pull Day", "Upper Pull & Core", [
                        ("Doorway Row", "Back", 4, "10–15", 60),
                        ("Superman", "Back", 3, "12–15", 45),
                        ("Towel Curl", "Biceps", 3, "12–15", 45),
                        ("Hollow Hold", "Core", 3, "30s", 45)
                    ]),
                    ("Leg Day", "Lower Body", [
                        ("Bodyweight Squat", "Quads", 4, "15–25", 60),
                        ("Walking Lunge", "Quads", 3, "12 / leg", 60),
                        ("Glute Bridge", "Glutes", 3, "15–20", 45),
                        ("Calf Raise", "Calves", 4, "20–25", 30)
                    ])
                ]
            )
        ]
    }

    /// Builds a read-only seeded program with ordered days and exercises.
    private static func program(
        name: String,
        summary: String,
        goal: ProgramGoal,
        days: [Day]
    ) -> Program {
        let p = Program(
            name: name,
            summary: summary,
            goal: goal.rawValue,
            isCustom: false
        )
        p.days = days.enumerated().map { dayIndex, day in
            let d = WorkoutDay(name: day.0, focus: day.1, order: dayIndex)
            d.exercises = day.2.enumerated().map { exIndex, e in
                Exercise(
                    name: e.0,
                    muscleGroup: e.1,
                    targetSets: e.2,
                    targetReps: e.3,
                    restSeconds: e.4,
                    order: exIndex
                )
            }
            return d
        }
        return p
    }
}
