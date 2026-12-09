//
//  SearchView.swift
//  Holonet
//
//  Created by Joseph Swensen on 12/3/26.
//

import SwiftUI

struct SearchView: View {
    @State private var viewModel = SearchViewModel()

    var body: some View {
        NavigationStack {
            if !viewModel.message.isEmpty {
                Text(viewModel.message)
            }
            List {
                ForEach(viewModel.results) { result in
                    VStack {
                        Text(result.name)
                        Text(result.birthYear)
                            .tint(.secondary)
                    }
                }
            }
            .searchable(text: $viewModel.searchText)
            .onChange(of: viewModel.searchText) {
                viewModel.searchTextChanged()
            }
        }
        .navigationTitle("Search")
    }
}
