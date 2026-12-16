import Foundation

struct FakeMenuService: MenuServiceProtocol {
    
    private static let imageURL = URL(fileURLWithPath: "/preview-menu-image.png")

    static let sampleItems: [MenuItem] = [
        MenuItem(id: 1, name: "Tomato Soup", detailText: "Roasted tomatoes and basil.",
                 price: 4.5, category: "soups", imageURL: imageURL),
        MenuItem(id: 2, name: "Chicken Noodle Soup", detailText: "Chicken, noodles, and vegetables.",
                 price: 5.5, category: "soups", imageURL: imageURL),
        MenuItem(id: 3, name: "Garden Salad", detailText: "Fresh greens with a lemon dressing.",
                 price: 6, category: "salads", imageURL: imageURL),
        MenuItem(id: 4, name: "Caesar Salad", detailText: "Romaine, parmesan, and croutons.",
                 price: 7, category: "salads", imageURL: imageURL)
    ]

    func fetchCategories() async throws -> [String] {
        ["soups", "salads", "desserts"]
    }

    func fetchMenuItems(category: String) async throws -> [MenuItem] {
        Self.sampleItems.filter { $0.category == category }
    }

    func submitOrder(menuIDs: [Int]) async throws -> Int {
        15
    }
}

struct FailingMenuService: MenuServiceProtocol {
    func fetchCategories() async throws -> [String] {
        throw NetworkError.badStatusCode(500)
    }

    func fetchMenuItems(category: String) async throws -> [MenuItem] {
        throw NetworkError.badStatusCode(500)
    }

    func submitOrder(menuIDs: [Int]) async throws -> Int {
        throw NetworkError.badStatusCode(500)
    }
}
