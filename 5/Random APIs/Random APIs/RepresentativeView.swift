//
//  RepresentativeView.swift
//  Random APIs
//
//  Created by Joseph Swensen on 12/16/26.
//

import SwiftUI
import Foundation

struct RepresentativeView: View {
    @State private var search: String = ""
    @State private var results: [Representative] = []
    var representativeAPI: RepresentativeAPIController?

    var body: some View {
        List(results) { representative in
            Text(representative.name)
        }
        .searchable(text: $search)
        .task(id: search) {
            guard !search.isEmpty, let api = representativeAPI else { return }
            
            do {
                results = try await api.fetchRepresentatives(zip: search)!
            } catch {
                print("Error fetching representatives: \(error)")
            }
        }
    }
}
