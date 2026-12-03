//
//  SWAPIService.swift
//  Holonet
//

import Foundation

struct SWAPIService {
    let baseURL = "https://swapi.dev/api"

    // Part 2: Write fetchPerson(id:) here
    func fetchPerson(id: Int) async -> Person? {
        try? await Task.sleep(for: .seconds(1))
        
        guard let url = URL(string:"\(baseURL)/people/\(id)/") else {
            return nil
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200 else {
                return nil
            }

            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode(Person.self, from: data)
        } catch {
            print(error)
            return nil
        }
    }
    
    func searchPeople(matching searchText: String) async -> [Person]? {
        guard var urlComponents = URLComponents(string: "\(baseURL)/people/") else {
            return nil
        }
        urlComponents.queryItems = [URLQueryItem(name: "search", value: searchText)]

        guard let url = urlComponents.url else {
            return nil
        }

        var request = URLRequest(url: url)
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200 else {
                return nil
            }

            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode(PeopleSearchResponse.self, from: data).results
        } catch {
            print(error)
            return nil
        }
    }
}
