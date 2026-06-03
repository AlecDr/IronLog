import Foundation

/// Keys for every piece of UI chrome text in the app.
enum UIStringKey: String {
    case getStartedTitle, welcomeTitle, welcomeBody, yourName, namePlaceholder
    case useMetric, createAccount
    case lockedTitle, unlockFaceID
    case tabPrograms, tabProfile
    case myPrograms, library, newProgram, daysWeek, exercisesWord, restWord
    case trainingDays, edit, duplicate, copySuffix
    case exercisesSection
    case howToTitle, stepsSection, targetMuscle, setsLabel, repsLabel, restLabel
    case startPosition, finishPosition, noGuide
    case details, programNamePh, summaryPh, goal, addDay, untitledDay
    case cancel, save, done, newProgramTitle, editProgramTitle
    case dayNamePh, focusPh, addExercise, editDayTitle
    case nameField, muscleGroupField, targets, repsPh, notesSection, notesPh
    case chooseFromLibrary, customExercise, exerciseSection, setsStepper, restStepper
    case account, memberSince, language, lockNow, resetApp
    case resetFooter, resetTitle, resetConfirm, resetMessage, deleteAllData
    case goalStrength, goalHypertrophy, goalGeneral, goalEndurance, goalBeginner
    case demonstrations, demoAnimated, demoStatic, demonstration
}

enum UIStrings {
    static let table: [UIStringKey: [AppLanguage: String]] = [
        .getStartedTitle: [.en: "Get Started", .es: "Empezar", .ptBR: "Começar"],
        .welcomeTitle: [.en: "Welcome to IronLog 💪", .es: "Bienvenido a IronLog 💪", .ptBR: "Bem-vindo ao IronLog 💪"],
        .welcomeBody: [
            .en: "Create a local account on this device. Your data stays on your phone and is unlocked with Face ID.",
            .es: "Crea una cuenta local en este dispositivo. Tus datos se quedan en tu teléfono y se desbloquean con Face ID.",
            .ptBR: "Crie uma conta local neste dispositivo. Seus dados ficam no seu celular e são desbloqueados com Face ID."
        ],
        .yourName: [.en: "Your name", .es: "Tu nombre", .ptBR: "Seu nome"],
        .namePlaceholder: [.en: "e.g. Alex", .es: "p. ej. Alex", .ptBR: "ex.: Alex"],
        .useMetric: [.en: "Use metric (kg)", .es: "Usar métrico (kg)", .ptBR: "Usar métrico (kg)"],
        .createAccount: [.en: "Create Account", .es: "Crear cuenta", .ptBR: "Criar conta"],

        .lockedTitle: [.en: "IronLog is locked", .es: "IronLog está bloqueado", .ptBR: "O IronLog está bloqueado"],
        .unlockFaceID: [.en: "Unlock with Face ID", .es: "Desbloquear con Face ID", .ptBR: "Desbloquear com Face ID"],

        .tabPrograms: [.en: "Programs", .es: "Programas", .ptBR: "Programas"],
        .tabProfile: [.en: "Profile", .es: "Perfil", .ptBR: "Perfil"],

        .myPrograms: [.en: "My Programs", .es: "Mis programas", .ptBR: "Meus programas"],
        .library: [.en: "Library", .es: "Biblioteca", .ptBR: "Biblioteca"],
        .newProgram: [.en: "New Program", .es: "Nuevo programa", .ptBR: "Novo programa"],
        .daysWeek: [.en: "days/week", .es: "días/semana", .ptBR: "dias/semana"],
        .exercisesWord: [.en: "exercises", .es: "ejercicios", .ptBR: "exercícios"],
        .restWord: [.en: "rest", .es: "descanso", .ptBR: "descanso"],

        .trainingDays: [.en: "Training Days", .es: "Días de entrenamiento", .ptBR: "Dias de treino"],
        .edit: [.en: "Edit", .es: "Editar", .ptBR: "Editar"],
        .duplicate: [.en: "Duplicate", .es: "Duplicar", .ptBR: "Duplicar"],
        .copySuffix: [.en: "(Copy)", .es: "(Copia)", .ptBR: "(Cópia)"],
        .exercisesSection: [.en: "Exercises", .es: "Ejercicios", .ptBR: "Exercícios"],

        .howToTitle: [.en: "How to perform", .es: "Cómo realizarlo", .ptBR: "Como executar"],
        .stepsSection: [.en: "Steps", .es: "Pasos", .ptBR: "Passos"],
        .targetMuscle: [.en: "Target muscle", .es: "Músculo objetivo", .ptBR: "Músculo alvo"],
        .setsLabel: [.en: "Sets", .es: "Series", .ptBR: "Séries"],
        .repsLabel: [.en: "Reps", .es: "Reps", .ptBR: "Reps"],
        .restLabel: [.en: "Rest", .es: "Descanso", .ptBR: "Descanso"],
        .startPosition: [.en: "Start", .es: "Inicio", .ptBR: "Início"],
        .finishPosition: [.en: "Finish", .es: "Final", .ptBR: "Final"],
        .noGuide: [.en: "No guide available for this exercise yet.", .es: "Aún no hay guía para este ejercicio.", .ptBR: "Ainda não há guia para este exercício."],

        .details: [.en: "Details", .es: "Detalles", .ptBR: "Detalhes"],
        .programNamePh: [.en: "Program name", .es: "Nombre del programa", .ptBR: "Nome do programa"],
        .summaryPh: [.en: "Summary (optional)", .es: "Resumen (opcional)", .ptBR: "Resumo (opcional)"],
        .goal: [.en: "Goal", .es: "Objetivo", .ptBR: "Objetivo"],
        .addDay: [.en: "Add Day", .es: "Añadir día", .ptBR: "Adicionar dia"],
        .untitledDay: [.en: "Untitled Day", .es: "Día sin título", .ptBR: "Dia sem título"],
        .cancel: [.en: "Cancel", .es: "Cancelar", .ptBR: "Cancelar"],
        .save: [.en: "Save", .es: "Guardar", .ptBR: "Salvar"],
        .done: [.en: "Done", .es: "Listo", .ptBR: "Concluir"],
        .newProgramTitle: [.en: "New Program", .es: "Nuevo programa", .ptBR: "Novo programa"],
        .editProgramTitle: [.en: "Edit Program", .es: "Editar programa", .ptBR: "Editar programa"],
        .dayNamePh: [.en: "Day name (e.g. Push A)", .es: "Nombre del día (p. ej. Empuje A)", .ptBR: "Nome do dia (ex.: Empurrar A)"],
        .focusPh: [.en: "Focus (e.g. Chest & Triceps)", .es: "Enfoque (p. ej. Pecho y tríceps)", .ptBR: "Foco (ex.: Peito e tríceps)"],
        .addExercise: [.en: "Add Exercise", .es: "Añadir ejercicio", .ptBR: "Adicionar exercício"],
        .editDayTitle: [.en: "Edit Day", .es: "Editar día", .ptBR: "Editar dia"],
        .nameField: [.en: "Name", .es: "Nombre", .ptBR: "Nome"],
        .muscleGroupField: [.en: "Muscle group", .es: "Grupo muscular", .ptBR: "Grupo muscular"],
        .targets: [.en: "Targets", .es: "Objetivos", .ptBR: "Metas"],
        .repsPh: [.en: "Reps (e.g. 8–12)", .es: "Reps (p. ej. 8–12)", .ptBR: "Reps (ex.: 8–12)"],
        .notesSection: [.en: "Notes", .es: "Notas", .ptBR: "Notas"],
        .notesPh: [.en: "Notes (optional)", .es: "Notas (opcional)", .ptBR: "Notas (opcional)"],
        .chooseFromLibrary: [.en: "Choose from library", .es: "Elegir de la biblioteca", .ptBR: "Escolher da biblioteca"],
        .customExercise: [.en: "Custom exercise", .es: "Ejercicio personalizado", .ptBR: "Exercício personalizado"],
        .exerciseSection: [.en: "Exercise", .es: "Ejercicio", .ptBR: "Exercício"],
        .setsStepper: [.en: "Sets", .es: "Series", .ptBR: "Séries"],
        .restStepper: [.en: "Rest", .es: "Descanso", .ptBR: "Descanso"],

        .account: [.en: "Account", .es: "Cuenta", .ptBR: "Conta"],
        .memberSince: [.en: "Member since", .es: "Miembro desde", .ptBR: "Membro desde"],
        .language: [.en: "Language", .es: "Idioma", .ptBR: "Idioma"],
        .lockNow: [.en: "Lock Now", .es: "Bloquear ahora", .ptBR: "Bloquear agora"],
        .resetApp: [.en: "Reset App", .es: "Restablecer app", .ptBR: "Redefinir app"],
        .resetFooter: [
            .en: "Removes your account and all programs from this device.",
            .es: "Elimina tu cuenta y todos los programas de este dispositivo.",
            .ptBR: "Remove sua conta e todos os programas deste dispositivo."
        ],
        .resetTitle: [.en: "Reset everything?", .es: "¿Restablecer todo?", .ptBR: "Redefinir tudo?"],
        .resetConfirm: [.en: "Delete all data", .es: "Eliminar todos los datos", .ptBR: "Excluir todos os dados"],
        .resetMessage: [
            .en: "This deletes your account and every custom program. This can't be undone.",
            .es: "Esto elimina tu cuenta y todos los programas personalizados. No se puede deshacer.",
            .ptBR: "Isso exclui sua conta e todos os programas personalizados. Não pode ser desfeito."
        ],
        .deleteAllData: [.en: "Delete all data", .es: "Eliminar datos", .ptBR: "Excluir dados"],

        .goalStrength: [.en: "Strength", .es: "Fuerza", .ptBR: "Força"],
        .goalHypertrophy: [.en: "Hypertrophy", .es: "Hipertrofia", .ptBR: "Hipertrofia"],
        .goalGeneral: [.en: "General Fitness", .es: "Fitness general", .ptBR: "Condicionamento geral"],
        .goalEndurance: [.en: "Endurance", .es: "Resistencia", .ptBR: "Resistência"],
        .goalBeginner: [.en: "Beginner", .es: "Principiante", .ptBR: "Iniciante"],

        .demonstrations: [.en: "Demonstrations", .es: "Demostraciones", .ptBR: "Demonstrações"],
        .demoAnimated: [.en: "Animated", .es: "Animadas", .ptBR: "Animadas"],
        .demoStatic: [.en: "Static (start / finish)", .es: "Estáticas (inicio / final)", .ptBR: "Estáticas (início / final)"],
        .demonstration: [.en: "Demonstration", .es: "Demostración", .ptBR: "Demonstração"]
    ]
}
