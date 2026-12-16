//
//  MenuListView.swift
//  Restaurant
//

import SwiftUI

struct MenuListView: View {
    let category: String

    @State private var viewModel: MenuListViewModel

    init(category: String, viewModel: MenuListViewModel) {
        self.category = category
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        Group {
            switch viewModel.state {
            case .loading:
                LoadingView()
            case .loaded(let menuItems):
                menuList(menuItems)
            case .failed(let message):
                ErrorView(message: message) {
                    Task {
                        await viewModel.loadMenuItems(category: category)
                    }
                }
            }
        }
        .navigationTitle(category.capitalized)
        .task(id: category) {
            await viewModel.loadMenuItems(category: category)
        }
    }

    
    func menuList(_ menuItems: [MenuItem]) -> some View {
        List(menuItems) { menuItem in
            NavigationLink(value: menuItem) {
                MenuItemRow(menuItem: menuItem)
            }
        }
    }
}

#Preview("Loaded") {
    NavigationStack {
        MenuListView(category: "soups", viewModel: MenuListViewModel(menuService: FakeMenuService()))
            .navigationDestination(for: MenuItem.self) { menuItem in
                MenuItemDetailView(menuItem: menuItem)
            }
    }
    .environment(OrderViewModel(menuService: FakeMenuService()))
}
