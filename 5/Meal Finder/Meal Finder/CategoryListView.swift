//
//  CategoryListView.swift
//  Meal Finder
//
//  Created by Joseph Swensen on 12/1/26.
//

import SwiftUI


struct CategoryListView: View {
    @State private var viewModel = CategoryListViewModel()

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .loading:
                    ProgressView()
                case .loaded(let categories):
                    List {
                        ForEach(categories, id: \.idCategory) { category in
                            HStack {
                                AsyncImage(url: URL(string: category.strCategoryThumb)) { imageIsLoading in
                                    switch imageIsLoading {
                                    case .empty:
                                        ProgressView()
                                    case .success(let image):
                                        image
                                            .resizable()
                                            .scaledToFit()
                                    case .failure:
                                        Image(systemName: "photo")
                                    @unknown default:
                                    ProgressView()
                                    }
                                }
                                .frame(width: 60, height: 60)

                                VStack(alignment: .leading) {
                                    Text(category.strCategory)
                                        .font(.headline)
                                    Text(category.strCategoryDescription)
                                        .font(.caption)
                                        .lineLimit(2)
                                }
                            }
                        }
                    }
                case .failed(let message):
                    VStack {
                        Text(message)
                        Button("Try Again") {
                            Task {
                                await viewModel.loadCategories()
                            }
                        }
                    }
                }
            }
            .navigationTitle("Categories")
        }
        .task {
            await viewModel.loadCategories()
        }
    }
}

#Preview {
    CategoryListView()
}
