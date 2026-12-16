//
//  ContentView.swift
//  Random APIs
//
//  Created by Joseph Swensen on 12/15/26.
//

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
        }
    }

}

#Preview {
    ContentView()
        .modelContainer(for: SavedDog.self, inMemory: true)
}
