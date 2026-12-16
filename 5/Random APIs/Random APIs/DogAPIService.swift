//
//  DogAPIService.swift
//  Random APIs
//
//  Created by Joseph Swensen on 12/15/26.
//

import SwiftData
import Foundation

protocol DogAPIServiceProtocol {
    func getRandomDog() async throws -> URL?
}

struct Dog: Codable {
    var message: String
    var status: String
}

class DogAPIService: DogAPIServiceProtocol {
    
    func getRandomDog() async throws -> URL? {
        let url = URL(string: "https://dog.ceo/api/breeds/image/random")!
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse,
                      http.statusCode == 200 else {
                    throw URLError(.badServerResponse)
                }
        let decoder = JSONDecoder()
        
        let decoded = try decoder.decode(Dog.self, from: data)
        return URL(string: decoded.message) ?? nil
    }
    
}


class FakeDogAPIService {
    var dog1 = Dog(message: "image1", status: "succses")
    var dog2 = Dog(message: "image2", status: "succses")
    var dog3 = Dog(message: "image3", status: "succses")
}
