import SwiftUI

struct MainTabView: View {
    @Environment(LocalizationManager.self) private var loc

    var body: some View {
        TabView {
            ProgramListView()
                .tabItem { Label(loc.t(.tabPrograms), systemImage: "dumbbell.fill") }
            ProfileView()
                .tabItem { Label(loc.t(.tabProfile), systemImage: "person.fill") }
        }
    }
}
