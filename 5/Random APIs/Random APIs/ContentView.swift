import SwiftUI
import SwiftData

struct ContentView: View {
    var body: some View {
        TabView {
            NavigationStack {
                DogListCell()
            }
            .tabItem {
                Label("Dog", systemImage: "dog")
            }

            NavigationStack {
                RepresentativeView()
            }
            .tabItem {
                Label("Representative", systemImage: "person")
            }

            NavigationStack {
                NobelPrizeView()
            }
            .tabItem {
                Label("Nobel", systemImage: "trophy")
            }
        }
        .tint(.green)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: [SavedDog.self, CachedNobelYear.self], inMemory: true)
}
