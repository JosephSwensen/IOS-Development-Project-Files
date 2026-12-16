//
//  Models.swift
//  Restaurant
//

import Foundation

struct MenuItem: Identifiable, Hashable, Codable {
    let id: Int
    let name: String
    let detailText: String
    let price: Double
    let category: String
    let imageURL: URL

    enum CodingKeys: String, CodingKey {
        case id, name, price, category
        case detailText = "description"
        case imageURL = "image_url"
    }
}

extension MenuItem {
    
    static let sample = MenuItem(
        id: 1,
        name: "Tomato Soup",
        detailText: "Roasted tomatoes and basil, served with bread.",
        price: 4.5,
        category: "soups",
        imageURL: URL(string: "http://localhost:8080/images/1.png")!
    )
}

struct CategoriesResponse: Codable {
    let categories: [String]
}

struct MenuResponse: Codable {
    let items: [MenuItem]
}

struct OrderRequest: Codable {
    let menuIds: [Int]
}

struct OrderResponse: Codable {
    let prepTime: Int

    enum CodingKeys: String, CodingKey {
        case prepTime = "preparation_time"
    }
}
