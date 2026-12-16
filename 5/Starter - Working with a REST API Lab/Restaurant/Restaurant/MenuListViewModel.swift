import Foundation
import Observation

enum MenuListState: Equatable {
    case loading
    case loaded([MenuItem])
    case failed(String)
}

@MainActor
@Observable
class MenuListViewModel {
    let menuService: any MenuServiceProtocol

    init(menuService: any MenuServiceProtocol = MenuService()) {
        self.menuService = menuService
    }

    private(set) var state: MenuListState = .loading

    func loadMenuItems(category: String) async {
        state = .loading

        do {
            state = .loaded(try await menuService.fetchMenuItems(category: category))
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
