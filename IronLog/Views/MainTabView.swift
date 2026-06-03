import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            ProgramListView()
                .tabItem { Label("Programs", systemImage: "dumbbell.fill") }
            ProfileView()
                .tabItem { Label("Profile", systemImage: "person.fill") }
        }
    }
}
