//
//  Random_APIsApp.swift
//  Random APIs
//
//  Created by Joseph Swensen on 12/15/26.
//

import SwiftUI
import SwiftData

@main
struct Random_APIsApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            SavedDog.self,
            CachedNobelYear.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
