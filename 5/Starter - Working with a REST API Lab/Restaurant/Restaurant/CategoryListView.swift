//
//  CategoryListView.swift
//  Restaurant
//

import SwiftUI

struct CategoryListView: View {
    @State private var viewModel: CategoryListViewModel

    init(viewModel: CategoryListViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .loading:
                    LoadingView()
                case .loaded(let categories):
                    categoryList(categories)
                case .failed(let message):
                    ErrorView(message: message) {
                        Task {
                            await viewModel.loadCategories()
                        }
                    }
                }
            }
            .navigationTitle("Menu")
            .navigationDestination(for: String.self) { category in
                MenuListView(
                    category: category,
                    viewModel: MenuListViewModel(menuService: viewModel.menuService)
                )
            }
            .navigationDestination(for: MenuItem.self) { menuItem in
                MenuItemDetailView(menuItem: menuItem)
            }
            .task {
                await viewModel.loadCategories()
            }
        }
    }

    func categoryList(_ categories: [String]) -> some View {
        List(categories, id: \.self) { category in
            NavigationLink(category.capitalized, value: category)
        }
    }
}

#Preview("Loaded") {
    CategoryListView(viewModel: CategoryListViewModel(menuService: FakeMenuService()))
        .environment(OrderViewModel(menuService: FakeMenuService()))
}

#Preview("Failed") {
    CategoryListView(viewModel: CategoryListViewModel(menuService: FailingMenuService()))
        .environment(OrderViewModel(menuService: FailingMenuService()))
}
