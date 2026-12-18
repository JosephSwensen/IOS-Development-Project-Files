import SwiftUI
import Foundation

struct RepresentativeView: View {
    let options = ["Senators", "Representative"]
    @State private var selectedOption = "Senators"
    @State private var search = ""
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
            .pickerStyle(.segmented)
            .padding(.horizontal)

            if selectedOption == "Representative" {
                List(representativesResults) { representative in
                    RepresentativeRow(representative: representative)
                }
                .searchable(text: $search, prompt: "ZIP code or state")
            } else {
                List(senatorsResults) { senator in
                    RepresentativeRow(representative: senator)
                }
                .searchable(text: $search, prompt: "ZIP code or state")
            }
        }
        .navigationTitle("Representatives")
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
            }

            do {
                senatorsResults = try await representativeAPI.fetchsenators(zip: query) ?? []
            } catch {
                senatorsResults = []
            }
        }
    }
}

private struct RepresentativeRow: View {
    let representative: Representative

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(representative.name)
                .font(.headline)

            Text("\(representative.party) • \(representative.state)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}
