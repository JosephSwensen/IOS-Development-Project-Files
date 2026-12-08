//
//  SearchHistory.swift
//  Holonet
//
//  Created by Joseph Swensen on 12/8/26.
//

struct SearchHistory {
    var searches: [String] = []
}

actor SearchHistoryStore {
    var savedSearches: [String] = []

    func save(_ history: SearchHistory) {
        savedSearches = history.searches
    }
}
