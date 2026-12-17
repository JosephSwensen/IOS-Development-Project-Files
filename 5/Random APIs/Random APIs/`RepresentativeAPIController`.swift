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
    let id: UUID
    let name: String
    let party: String
    let state: String
    let district: String
    let phone: String
    let office: String
    let link: String
}

protocol RepresentativeAPIControllerProtocol {
    func fetchRepresentatives(zip: String) async throws -> [Representative]?
}

class RepresentativeAPIController: RepresentativeAPIControllerProtocol {
    
    func fetchRepresentatives(zip: String) async throws -> [Representative]? {
        let url = URL(string: "https://whoismyrepresentative.com/getall_mems.php?zip=\(zip)&output=json")!

        let (data, _) = try await URLSession.shared.data(from: url)

        let response = try JSONDecoder().decode(RepresentativeResponse.self, from: data)

        return response.results
    }
}
