//
//  ContentView.swift
//  Holonet
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Cockpit", systemImage: "airplane") {
                CockpitView()
            }
            Tab("People", systemImage: "person.3") {
                PersonView()
            }
            Tab("Search", systemImage: "magnifyingglass") {
                SearchView()
            }
        }
    }
}

#Preview {
    ContentView()
}
