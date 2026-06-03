import Foundation

/// One prescribed exercise in a library program: which guide + sets/reps/rest.
struct CatalogExercise {
    let guideKey: String
    let sets: Int
    let reps: String
    let rest: Int
}

/// A localized training day within a library program.
struct CatalogDay {
    let name: [AppLanguage: String]
    let focus: [AppLanguage: String]
    let exercises: [CatalogExercise]
}

/// A read-only, localized library program.
struct CatalogProgram: Identifiable {
    let key: String
    let name: [AppLanguage: String]
    let summary: [AppLanguage: String]
    let goal: ProgramGoal
    let days: [CatalogDay]

    var id: String { key }
}

private func L(_ t: (String, String, String)) -> [AppLanguage: String] {
    [.en: t.0, .es: t.1, .ptBR: t.2]
}
private func ex(_ key: String, _ sets: Int, _ reps: String, _ rest: Int) -> CatalogExercise {
    CatalogExercise(guideKey: key, sets: sets, reps: reps, rest: rest)
}
private func day(_ name: (String, String, String), _ focus: (String, String, String), _ exs: [CatalogExercise]) -> CatalogDay {
    CatalogDay(name: L(name), focus: L(focus), exercises: exs)
}

enum ProgramCatalog {
    static func program(_ key: String) -> CatalogProgram? {
        programs.first { $0.key == key }
    }

    static let programs: [CatalogProgram] = [
        CatalogProgram(
            key: "ppl",
            name: L(("Push Pull Legs", "Empuje Tirón Pierna", "Empurrar Puxar Pernas")),
            summary: L((
                "Classic 6-day hypertrophy split hitting each muscle twice a week.",
                "Clásica división de 6 días para hipertrofia que trabaja cada músculo dos veces por semana.",
                "Clássica divisão de 6 dias para hipertrofia que treina cada músculo duas vezes por semana."
            )),
            goal: .hypertrophy,
            days: [
                day(("Push A", "Empuje A", "Empurrar A"), ("Chest, Shoulders & Triceps", "Pecho, hombros y tríceps", "Peito, ombros e tríceps"), [
                    ex("bench_press", 4, "6–8", 120), ex("overhead_press", 3, "8–10", 120),
                    ex("incline_db_press", 3, "8–12", 90), ex("lateral_raise", 3, "12–15", 60),
                    ex("triceps_pushdown", 3, "10–15", 60)
                ]),
                day(("Pull A", "Tirón A", "Puxar A"), ("Back & Biceps", "Espalda y bíceps", "Costas e bíceps"), [
                    ex("deadlift", 3, "5", 180), ex("pull_up", 3, "6–10", 120),
                    ex("barbell_row", 3, "8–10", 90), ex("face_pull", 3, "12–15", 60),
                    ex("barbell_curl", 3, "10–12", 60)
                ]),
                day(("Legs A", "Pierna A", "Perna A"), ("Quads, Hamstrings & Calves", "Cuádriceps, isquios y pantorrillas", "Quadríceps, posteriores e panturrilhas"), [
                    ex("back_squat", 4, "6–8", 150), ex("romanian_deadlift", 3, "8–10", 120),
                    ex("leg_press", 3, "10–12", 90), ex("leg_curl", 3, "10–12", 60),
                    ex("calf_raise", 4, "12–15", 45)
                ]),
                day(("Push B", "Empuje B", "Empurrar B"), ("Shoulders & Chest Focus", "Enfoque hombros y pecho", "Foco em ombros e peito"), [
                    ex("overhead_press", 4, "6–8", 120), ex("incline_db_press", 3, "8–10", 120),
                    ex("cable_fly", 3, "12–15", 60), ex("lateral_raise", 3, "12–15", 60),
                    ex("dips", 3, "8–12", 90)
                ]),
                day(("Pull B", "Tirón B", "Puxar B"), ("Width & Arms", "Amplitud y brazos", "Largura e braços"), [
                    ex("lat_pulldown", 4, "8–10", 90), ex("seated_cable_row", 3, "8–12", 90),
                    ex("inverted_row", 3, "10–12", 60), ex("face_pull", 3, "12–15", 45),
                    ex("hammer_curl", 3, "10–12", 60)
                ]),
                day(("Legs B", "Pierna B", "Perna B"), ("Posterior Chain", "Cadena posterior", "Cadeia posterior"), [
                    ex("front_squat", 4, "6–8", 150), ex("hip_thrust", 3, "8–10", 120),
                    ex("walking_lunge", 3, "10–12", 90), ex("leg_curl", 3, "12–15", 60),
                    ex("calf_raise", 4, "12–20", 45)
                ])
            ]
        ),

        CatalogProgram(
            key: "upper_lower",
            name: L(("Upper / Lower", "Superior / Inferior", "Superior / Inferior")),
            summary: L((
                "4-day split balancing strength and size across upper and lower body.",
                "División de 4 días que equilibra fuerza y tamaño en tren superior e inferior.",
                "Divisão de 4 dias equilibrando força e tamanho entre membros superiores e inferiores."
            )),
            goal: .strength,
            days: [
                day(("Upper A", "Superior A", "Superior A"), ("Strength Focus", "Enfoque fuerza", "Foco em força"), [
                    ex("bench_press", 4, "5", 150), ex("barbell_row", 4, "6–8", 120),
                    ex("overhead_press", 3, "6–8", 120), ex("pull_up", 3, "6–10", 90),
                    ex("barbell_curl", 3, "10–12", 60)
                ]),
                day(("Lower A", "Inferior A", "Inferior A"), ("Strength Focus", "Enfoque fuerza", "Foco em força"), [
                    ex("back_squat", 4, "5", 180), ex("romanian_deadlift", 3, "8–10", 120),
                    ex("leg_press", 3, "10–12", 90), ex("calf_raise", 4, "12–15", 45),
                    ex("hanging_leg_raise", 3, "12–15", 60)
                ]),
                day(("Upper B", "Superior B", "Superior B"), ("Hypertrophy Focus", "Enfoque hipertrofia", "Foco em hipertrofia"), [
                    ex("incline_db_press", 4, "8–12", 90), ex("lat_pulldown", 4, "10–12", 90),
                    ex("lateral_raise", 3, "12–15", 60), ex("cable_fly", 3, "12–15", 60),
                    ex("triceps_pushdown", 3, "12–15", 60)
                ]),
                day(("Lower B", "Inferior B", "Inferior B"), ("Hypertrophy Focus", "Enfoque hipertrofia", "Foco em hipertrofia"), [
                    ex("deadlift", 3, "5", 180), ex("front_squat", 3, "8–10", 120),
                    ex("walking_lunge", 3, "12", 90), ex("leg_curl", 3, "12–15", 60),
                    ex("calf_raise", 4, "15–20", 45)
                ])
            ]
        ),

        CatalogProgram(
            key: "full_body",
            name: L(("Full Body 3×", "Cuerpo completo 3×", "Corpo todo 3×")),
            summary: L((
                "Hit everything three times a week — great for busy schedules.",
                "Trabaja todo el cuerpo tres veces por semana — ideal si tienes poco tiempo.",
                "Treine o corpo todo três vezes por semana — ótimo para agendas cheias."
            )),
            goal: .general,
            days: [
                day(("Full Body A", "Cuerpo completo A", "Corpo todo A"), ("Squat Focus", "Enfoque sentadilla", "Foco em agachamento"), [
                    ex("back_squat", 3, "5", 150), ex("bench_press", 3, "5", 150),
                    ex("barbell_row", 3, "8–10", 90), ex("plank", 3, "45s", 45)
                ]),
                day(("Full Body B", "Cuerpo completo B", "Corpo todo B"), ("Hinge Focus", "Enfoque bisagra", "Foco em dobradiça"), [
                    ex("deadlift", 3, "5", 180), ex("overhead_press", 3, "6–8", 120),
                    ex("lat_pulldown", 3, "10–12", 90), ex("hanging_leg_raise", 3, "12–15", 60)
                ]),
                day(("Full Body C", "Cuerpo completo C", "Corpo todo C"), ("Volume Day", "Día de volumen", "Dia de volume"), [
                    ex("front_squat", 3, "8–10", 120), ex("incline_db_press", 3, "10–12", 90),
                    ex("seated_cable_row", 3, "10–12", 90), ex("barbell_curl", 3, "12–15", 60)
                ])
            ]
        ),

        CatalogProgram(
            key: "bro_split",
            name: L(("Bro Split", "Bro Split", "Bro Split")),
            summary: L((
                "One muscle group per day, 5 days a week. High volume per session.",
                "Un grupo muscular por día, 5 días a la semana. Alto volumen por sesión.",
                "Um grupo muscular por dia, 5 dias por semana. Alto volume por sessão."
            )),
            goal: .hypertrophy,
            days: [
                day(("Chest Day", "Día de pecho", "Dia de peito"), ("Chest", "Pecho", "Peito"), [
                    ex("bench_press", 4, "8–10", 120), ex("incline_db_press", 4, "10–12", 90),
                    ex("cable_fly", 3, "12–15", 60), ex("dips", 3, "8–12", 90),
                    ex("push_up", 3, "15–20", 60)
                ]),
                day(("Back Day", "Día de espalda", "Dia de costas"), ("Back", "Espalda", "Costas"), [
                    ex("deadlift", 4, "6–8", 150), ex("pull_up", 4, "8–10", 90),
                    ex("barbell_row", 3, "8–10", 90), ex("lat_pulldown", 3, "10–12", 90),
                    ex("seated_cable_row", 3, "12–15", 60)
                ]),
                day(("Leg Day", "Día de pierna", "Dia de perna"), ("Legs", "Pierna", "Perna"), [
                    ex("back_squat", 4, "8–10", 150), ex("leg_press", 4, "10–12", 90),
                    ex("romanian_deadlift", 3, "10–12", 90), ex("leg_curl", 3, "12–15", 60),
                    ex("calf_raise", 4, "15–20", 45)
                ]),
                day(("Shoulder Day", "Día de hombros", "Dia de ombros"), ("Shoulders", "Hombros", "Ombros"), [
                    ex("overhead_press", 4, "8–10", 120), ex("arnold_press", 3, "10–12", 90),
                    ex("lateral_raise", 4, "12–15", 60), ex("face_pull", 3, "12–15", 45)
                ]),
                day(("Arm Day", "Día de brazos", "Dia de braços"), ("Biceps & Triceps", "Bíceps y tríceps", "Bíceps e tríceps"), [
                    ex("barbell_curl", 4, "8–12", 60), ex("close_grip_bench", 4, "8–10", 90),
                    ex("hammer_curl", 3, "10–12", 60), ex("triceps_pushdown", 3, "12–15", 60)
                ])
            ]
        ),

        CatalogProgram(
            key: "beginner_ab",
            name: L(("Beginner Strength A/B", "Fuerza para principiantes A/B", "Força para iniciantes A/B")),
            summary: L((
                "Simple alternating barbell program for new lifters, 3×/week.",
                "Programa sencillo con barra que alterna A/B para principiantes, 3 veces por semana.",
                "Programa simples com barra alternando A/B para iniciantes, 3×/semana."
            )),
            goal: .beginner,
            days: [
                day(("Workout A", "Entreno A", "Treino A"), ("Squat & Press", "Sentadilla y press", "Agachamento e supino"), [
                    ex("back_squat", 3, "5", 150), ex("bench_press", 3, "5", 150),
                    ex("barbell_row", 3, "5", 120)
                ]),
                day(("Workout B", "Entreno B", "Treino B"), ("Squat & Pull", "Sentadilla y tirón", "Agachamento e puxada"), [
                    ex("back_squat", 3, "5", 150), ex("overhead_press", 3, "5", 150),
                    ex("deadlift", 1, "5", 180)
                ])
            ]
        ),

        CatalogProgram(
            key: "home_bw",
            name: L(("Home Bodyweight", "En casa con peso corporal", "Em casa com peso corporal")),
            summary: L((
                "No equipment needed — train anywhere, 3 days a week.",
                "Sin equipo — entrena en cualquier lugar, 3 días a la semana.",
                "Sem equipamento — treine em qualquer lugar, 3 dias por semana."
            )),
            goal: .endurance,
            days: [
                day(("Push Day", "Día de empuje", "Dia de empurrar"), ("Upper Push & Core", "Empuje superior y core", "Empurrar superior e core"), [
                    ex("push_up", 4, "12–20", 60), ex("dips", 3, "10–15", 60), ex("plank", 3, "45s", 45)
                ]),
                day(("Pull Day", "Día de tirón", "Dia de puxar"), ("Upper Pull & Arms", "Tirón superior y brazos", "Puxar superior e braços"), [
                    ex("inverted_row", 4, "10–15", 60), ex("pull_up", 3, "6–10", 90), ex("hammer_curl", 3, "12–15", 45)
                ]),
                day(("Leg Day", "Día de pierna", "Dia de perna"), ("Lower Body", "Tren inferior", "Membros inferiores"), [
                    ex("bodyweight_squat", 4, "15–25", 60), ex("walking_lunge", 3, "12", 60),
                    ex("glute_bridge", 3, "15–20", 45), ex("calf_raise", 4, "20–25", 30)
                ])
            ]
        )
    ]
}
