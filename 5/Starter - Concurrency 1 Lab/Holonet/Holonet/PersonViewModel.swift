//
//  PersonViewModel.swift
//  Holonet
//
//  Created by Joseph Swensen on 12/5/26.
//

import Foundation
import Observation

struct PersonDetails {
    let person: Person
    let homeworld: Planet
    let firstFilm: Film
}

enum PersonState {
    case loading
    case loaded(PersonDetails)
    case failed(String)
}

@MainActor
@Observable
class PersonViewModel {
    var state: PersonState = .loading
    var currentID = 1
    private let service = SWAPIService()
    
    func loadPerson() async {
        let startTime = Date()
        state = .loading
        do {
            let fetchedPerson = try await service.fetchPerson(id: currentID)
            async let homeworld = service.fetchPlanet(from: fetchedPerson.homeworld)
            async let firstFilm = service.fetchFilm(from: fetchedPerson.films[0])
            state = .loaded(try await PersonDetails(
                person: fetchedPerson,
                homeworld: homeworld,
                firstFilm: firstFilm
            ))
            print("Loaded in \(Date().timeIntervalSince(startTime)) seconds")
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
    
    func loadNextPerson() async {
        currentID += 1
        await loadPerson()
    }
}
