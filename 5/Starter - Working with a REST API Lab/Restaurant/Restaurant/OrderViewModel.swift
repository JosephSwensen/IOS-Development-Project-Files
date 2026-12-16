import Foundation
import Observation

struct OrderRow: Identifiable {
    let id: UUID
    let menuItem: MenuItem
}

@MainActor
@Observable
class OrderViewModel {
    let menuService: any MenuServiceProtocol

    init(menuService: any MenuServiceProtocol = MenuService()) {
        self.menuService = menuService
    }

    var orderItems: [MenuItem] = [] {
        didSet {
            var remainingRows = orderRows
            orderRows = orderItems.map { item in
                if let index = remainingRows.firstIndex(where: { $0.menuItem == item }) {
                    return remainingRows.remove(at: index)
                }
                return OrderRow(id: UUID(), menuItem: item)
            }
        }
    }
    private(set) var orderRows: [OrderRow] = []
    private(set) var prepTime: Int?
    private(set) var errorMessage: String?
    private(set) var isSubmitting = false

    var total: Double {
        orderItems.reduce(0) { $0 + $1.price }
    }

    func submitOrder() async {
        guard !orderItems.isEmpty, !isSubmitting else { return }
        isSubmitting = true
        prepTime = nil
        errorMessage = nil
        defer { isSubmitting = false }

        do {
            prepTime = try await menuService.submitOrder(menuIDs: orderItems.map(\.id))
            orderItems.removeAll()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
