import Foundation

protocol MenuServiceProtocol: Sendable {
    func fetchCategories() async throws -> [String]
    func fetchMenuItems(category: String) async throws -> [MenuItem]
    func submitOrder(menuIDs: [Int]) async throws -> Int
}

struct MenuService: MenuServiceProtocol {
    func fetch<T: Decodable>(_ type: T.Type, from url: URL) async throws -> T {
        let (data, response) = try await URLSession.shared.data(from: url)
        try validate(response)
        return try JSONDecoder().decode(type, from: data)
    }

    func fetchCategories() async throws -> [String] {
        let response = try await fetch(CategoriesResponse.self, from: makeURL(path: "/categories"))
        return response.categories
    }

    func fetchMenuItems(category: String) async throws -> [MenuItem] {
        let url = try makeURL(path: "/menu", queryItems: [
            URLQueryItem(name: "category", value: category)
        ])
        let response = try await fetch(MenuResponse.self, from: url)
        return response.items
    }

    func submitOrder(menuIDs: [Int]) async throws -> Int {
        var request = URLRequest(url: try makeURL(path: "/order"))
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(OrderRequest(menuIds: menuIDs))
        let (data, response) = try await URLSession.shared.data(for: request)
        try validate(response)
        return try JSONDecoder().decode(OrderResponse.self, from: data).prepTime
    }

    private func makeURL(path: String, queryItems: [URLQueryItem]? = nil) throws -> URL {
        var components = URLComponents()
        components.scheme = "http"
        components.host = "localhost"
        components.port = 8080
        components.path = path
        components.queryItems = queryItems
        guard let url = components.url else {
            throw URLError(.badURL)
        }
        return url
    }

    private func validate(_ response: URLResponse) throws {
        guard let response = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        guard (200..<300).contains(response.statusCode) else {
            throw NetworkError.badStatusCode(response.statusCode)
        }
    }
}
