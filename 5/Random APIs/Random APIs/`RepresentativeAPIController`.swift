//
//  `RepresentativeAPIController`.swift
//  Random APIs
//
//  Created by Joseph Swensen on 12/16/26.
//

import SwiftData
import Foundation

struct RepresentativeResponse: Codable {
    let results: [Representative]
}

struct Representative: Codable, Identifiable {
    let name: String
    let party: String
    let state: String
    let district: String
    let phone: String
    let office: String
    let link: String
    
    var id: String {
        link
    }
}

protocol RepresentativeAPIControllerProtocol {
    func fetchRepresentatives(zip: String) async throws -> [Representative]?
}

class RepresentativeAPIController: RepresentativeAPIControllerProtocol {
    
    func fetchRepresentatives(zip: String) async throws -> [Representative]? {
        let query = zip.trimmingCharacters(in: .whitespacesAndNewlines)
        let targetURL: URL?

        if Int(query) != nil {
            targetURL = URL(string: "https://whoismyrepresentative.com/getall_mems.php?zip=\(query)&output=json")
        } else {
            targetURL = URL(string: "https://whoismyrepresentative.com/getall_reps_bystate.php?state=\(query)&output=json")
        }

        guard let url = targetURL else {
            return nil
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse,
              200 == http.statusCode else {
            throw URLError(.badServerResponse)
        }

        let responseData = try JSONDecoder().decode(RepresentativeResponse.self, from: data)
        return responseData.results
    }

    func fetchsenators(zip: String) async throws -> [Representative]? {
        let query = zip.trimmingCharacters(in: .whitespacesAndNewlines)
        let targetURL: URL?

        if Int(query) != nil {
            targetURL = URL(string: "https://whoismyrepresentative.com/getall_mems.php?zip=\(query)&output=json")
        } else {
            targetURL = URL(string: "https://whoismyrepresentative.com/getall_sens_bystate.php?state=\(query)&output=json")
        }

        guard let url = targetURL else {
            return nil
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse,
              200 == http.statusCode else {
            throw URLError(.badServerResponse)
        }

        let responseData = try JSONDecoder().decode(RepresentativeResponse.self, from: data)
        return responseData.results
    }
}
