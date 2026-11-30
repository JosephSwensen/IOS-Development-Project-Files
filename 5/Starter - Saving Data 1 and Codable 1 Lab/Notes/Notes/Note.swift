//
//  Note.swift
//  Notes
//
//  Created by Jane Madsen on 11/30/26.
//

import Foundation

struct Note: Identifiable, Codable {
    var id = UUID()
    var title: String
    var body: String
    var lastUpdated: Date
}

extension Note {
    static let sampleNotes: [Note] = [
        Note(
            title: "Groceries",
            body: "Eggs, milk, bread, two avocados, and something for Friday's potluck.",
            lastUpdated: Date(timeIntervalSinceNow: -3_600)
        ),
        Note(
            title: "App Ideas",
            body: "A plant watering tracker. A shared chore chart for roommates. A board game score keeper.",
            lastUpdated: Date(timeIntervalSinceNow: -86_400)
        ),
        Note(
            title: "Campus Info",
            body: "MTECH Lehi Campus\n2301 West Ashton Blvd, Lehi, UT 84048",
            lastUpdated: Date(timeIntervalSinceNow: -259_200)
        )
    ]
}
