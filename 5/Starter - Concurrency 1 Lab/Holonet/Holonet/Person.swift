//
//  Person.swift
//  Holonet
//

import Foundation

// One person from https://swapi.dev/api/people/1/
// Every value from SWAPI is a String, even height and mass,
// because some people have "unknown" in those fields.
struct Person: Codable, Identifiable, Sendable {
    var name: String
    var height: String
    var mass: String
    var hairColor: String
    var birthYear: String
    var homeworld: String
    var films: [String]
    var url: String

    var id: String { url }
}

struct PeopleSearchResponse: Codable {
    var count: Int
    var next: String?
    var results: [Person]
}

struct Planet: Codable, Sendable {
    var name: String
    var climate: String
    var population: String
}

struct Film: Codable, Sendable {
    var title: String
    var episodeId: Int
    var releaseDate: String
}
