import SwiftData
import SwiftUI

struct NobelPrizeView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \CachedNobelYear.year, order: .reverse) private var cachedYears: [CachedNobelYear]

    @State private var year = ""
    @State private var prizes: [NobelPrize] = []
    @State private var isLoading = false
    @State private var errorMessage: String?
    @State private var searchedYear: String?
    private let service = NobelPrizeService()

    var body: some View {
        List {
            Section {
                TextField("Enter a year", text: $year)
                    .keyboardType(.numberPad)

                Button("Search") {
                    search()
                }
                .disabled(year.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            } header: {
                Text("Find Nobel Prize winners")
            }

            if isLoading {
                HStack {
                    Spacer()
                    ProgressView("Loading…")
                    Spacer()
                }
            } else if let errorMessage {
                Text(errorMessage)
                    .foregroundStyle(.red)
            } else if let searchedYear, !prizes.isEmpty {
                Section("\(searchedYear) Winners") {
                    ForEach(prizes) { prize in
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text(prize.category.capitalized)
                                    .font(.headline)
                                Spacer()
                                Image(systemName: "medal")
                                    .foregroundStyle(.yellow)
                            }

                            ForEach(prize.laureates ?? []) { laureate in
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(laureate.displayName.isEmpty ? "Unknown laureate" : laureate.displayName)
                                        .font(.subheadline.weight(.semibold))

                                    if let motivation = laureate.motivation {
                                        Text(motivation)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
            } else {
                Text("Search for a year to see the winners.")
                    .foregroundStyle(.secondary)
            }

            if !cachedYears.isEmpty {
                Section("Downloaded Years") {
                    ForEach(cachedYears) { cached in
                        Button(cached.year) {
                            year = cached.year
                            prizes = cached.prizes
                            searchedYear = cached.year
                            errorMessage = nil
                        }
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Nobel Prizes")
    }

    private func search() {
        let trimmedYear = year.trimmingCharacters(in: .whitespacesAndNewlines)

        guard trimmedYear.count == 4, Int(trimmedYear) != nil else {
            errorMessage = "Enter a four-digit year."
            prizes = []
            searchedYear = nil
            return
        }

        if let cached = cachedYears.first(where: { $0.year == trimmedYear }) {
            prizes = cached.prizes
            searchedYear = trimmedYear
            errorMessage = nil
            return
        }

        isLoading = true
        errorMessage = nil

        Task {
            do {
                let downloadedPrizes = try await service.fetchPrizes(for: trimmedYear)
                modelContext.insert(CachedNobelYear(year: trimmedYear, prizes: downloadedPrizes))
                prizes = downloadedPrizes
                searchedYear = trimmedYear
            } catch {
                errorMessage = "Could not load that year."
                prizes = []
                searchedYear = nil
            }

            isLoading = false
        }
    }
}

#Preview {
    NavigationStack {
        NobelPrizeView()
    }
    .modelContainer(for: CachedNobelYear.self, inMemory: true)
}
