//
//  RepresentativeView.swift
//  Random APIs
//
//  Created by Joseph Swensen on 12/16/26.
//

import SwiftUI
import Foundation

struct RepresentativeView: View {
    let options = ["Senators", "Representative"]
    @State private var selectedOption: String = "Senators"
    @State private var search: String = ""
    @State private var representativesResults: [Representative] = []
    @State private var senatorsResults: [Representative] = []
    private let representativeAPI = RepresentativeAPIController()

    var body: some View {
        VStack {
            Picker("Search:", selection: $selectedOption) {
                ForEach(options, id: \.self) { option in
                    Text(option)
                }
            }
            if selectedOption == "Representative" {
                List(representativesResults) { representative in
                    Text(representative.name)
                }
                .searchable(text: $search)
            } else {
                List(senatorsResults) { senator in
                    Text(senator.name)
                }
                .searchable(text: $search)
            }
        }
        .task(id: search) {
            let query = search.trimmingCharacters(in: .whitespacesAndNewlines)

            guard !query.isEmpty else {
                representativesResults = []
                senatorsResults = []
                return
            }

            do {
                representativesResults = try await representativeAPI.fetchRepresentatives(zip: query) ?? []
            } catch {
                representativesResults = []
                print("Error fetching representatives: \(error)")
            }

            do {
                senatorsResults = try await representativeAPI.fetchsenators(zip: query) ?? []
            } catch {
                senatorsResults = []
                print("Error fetching senators: \(error)")
            }
        }
    }
}
