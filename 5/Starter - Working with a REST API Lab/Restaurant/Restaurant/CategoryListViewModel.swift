import Foundation
import Observation

enum CategoryListState: Equatable {
    case loading
    case loaded([String])
    case failed(String)
}

@MainActor
@Observable
final class CategoryListViewModel {
    let menuService: any MenuServiceProtocol

    init(menuService: any MenuServiceProtocol = MenuService()) {
        self.menuService = menuService
    }

    private(set) var state: CategoryListState = .loading

    func loadCategories() async {
        state = .loading

        do {
            state = .loaded(try await menuService.fetchCategories())
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
