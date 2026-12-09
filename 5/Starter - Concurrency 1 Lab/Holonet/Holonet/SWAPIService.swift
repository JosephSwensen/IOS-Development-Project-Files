//
//  SWAPIService.swift
//  Holonet
//

import Foundation

struct SWAPIService {
    let baseURL = "https://swapi.dev/api"
    let requestLog: RequestLog
    
    func fetchPerson(id: Int) async throws -> Person {
        try await Task.sleep(for: .seconds(1))

        guard let url = URL(string: "\(baseURL)/people/\(id)/") else {
            throw SWAPIError.badURL
        }
        await requestLog.recordRequest(to: url.absoluteString)

        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        guard httpResponse.statusCode == 200 else {
            throw SWAPIError.badStatusCode(httpResponse.statusCode)
        }

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(Person.self, from: data)
    }

    func fetchPlanet(from urlString: String) async throws -> Planet {
        try await Task.sleep(for: .seconds(1))

        guard let url = URL(string: urlString) else {
            throw SWAPIError.badURL
        }
        await requestLog.recordRequest(to: url.absoluteString)

        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        guard httpResponse.statusCode == 200 else {
            throw SWAPIError.badStatusCode(httpResponse.statusCode)
        }

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(Planet.self, from: data)
    }

    func fetchFilm(from urlString: String) async throws -> Film {
        try await Task.sleep(for: .seconds(1))

        guard let url = URL(string: urlString) else {
            throw SWAPIError.badURL
        }
        await requestLog.recordRequest(to: url.absoluteString)

        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        guard httpResponse.statusCode == 200 else {
            throw SWAPIError.badStatusCode(httpResponse.statusCode)
        }

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(Film.self, from: data)
    }

    func searchPeople(matching searchText: String) async throws -> [Person] {
        guard var urlComponents = URLComponents(string: "\(baseURL)/people/") else {
            throw SWAPIError.badURL
        }
        urlComponents.queryItems = [URLQueryItem(name: "search", value: searchText)]

        guard let url = urlComponents.url else {
            throw SWAPIError.badURL
        }

        var request = URLRequest(url: url)
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        await requestLog.recordRequest(to: url.absoluteString)
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        guard httpResponse.statusCode == 200 else {
            throw SWAPIError.badStatusCode(httpResponse.statusCode)
        }

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(PeopleSearchResponse.self, from: data).results
    }
}
