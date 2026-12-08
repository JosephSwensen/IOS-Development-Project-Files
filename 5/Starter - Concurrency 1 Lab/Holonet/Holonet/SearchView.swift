//
//  SearchView.swift
//  Holonet
//
//  Created by Joseph Swensen on 12/3/26.
//

import SwiftUI

struct SearchView: View {
    @State private var searchText = ""
    @State private var results: [Person] = []
    @State private var message = "Search for a person by name."
    private let service = SWAPIService(requestLog: RequestLog())
    
    func search() async {
        if searchText.isEmpty {
            results = []
            message = "Search for a person by name."
            return
        }
        results = []
        message = "Searching..."
        if let people = await service.searchPeople(matching: searchText) {
            results = people
            message = people.isEmpty ? "No one found." : ""
        } else {
            message = "The search didn't work. Try again."
        }
    }
    
    var body: some View {
        NavigationStack {
            if !message.isEmpty {
                Text(message)
            }
            List {
                ForEach(results) { result in
                    VStack {
                        Text(result.name)
                        Text(result.birthYear)
                            .tint(.secondary)
                    }
                }
            }
            .searchable(text: $searchText)
            .onSubmit(of: .search) {
                Task {
                    await search()
                }
            }
        }
        .navigationTitle("Search")
    }
}
