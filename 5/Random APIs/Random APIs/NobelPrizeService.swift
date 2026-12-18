import Foundation
import SwiftData

struct NobelPrizeResponse: Codable {
    let prizes: [NobelPrize]
}

struct NobelPrize: Codable, Identifiable {
    let year: String
    let category: String
    let laureates: [NobelLaureate]?

    var id: String {
        "\(year)-\(category)"
    }
}

struct NobelLaureate: Codable, Identifiable {
    let id: String
    let firstname: String?
    let surname: String?
    let motivation: String?

    var displayName: String {
        [firstname, surname]
            .compactMap { $0 }
            .joined(separator: " ")
    }
}

class NobelPrizeService {
    func fetchPrizes(for year: String) async throws -> [NobelPrize] {
        var components = URLComponents(string: "https://api.nobelprize.org/v1/prize.json")
        components?.queryItems = [URLQueryItem(name: "year", value: year)]

        guard let url = components?.url else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(NobelPrizeResponse.self, from: data).prizes
    }
}

@Model
class CachedNobelYear {
    @Attribute(.unique) var year: String
    var prizesData: Data
    var downloadedAt: Date

    init(year: String, prizes: [NobelPrize], downloadedAt: Date = .now) {
        self.year = year
        self.prizesData = (try? JSONEncoder().encode(prizes)) ?? Data()
        self.downloadedAt = downloadedAt
    }

    var prizes: [NobelPrize] {
        (try? JSONDecoder().decode([NobelPrize].self, from: prizesData)) ?? []
    }
}
