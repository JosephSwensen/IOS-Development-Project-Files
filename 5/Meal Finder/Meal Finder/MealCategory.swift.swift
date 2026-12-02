//
//  MealCategory.swift
//  Meal Finder
//
//  Created by Joseph Swensen on 12/1/26.
//

import SwiftUI

import Foundation

enum NetworkError: Error, LocalizedError {
    case badStatusCode(Int)

    var errorDescription: String? {
        switch self {
        case .badStatusCode(let code):
            return "The server returned error \(code)."
        }
    }
}

enum CategoryListState {
    case loading
    case loaded([MealCategory])
    case failed(String)
}

struct MealCategory: Codable {
    let idCategory: String
    let strCategory: String
    let strCategoryThumb: String
    let strCategoryDescription: String
}

struct CategoryListResponse: Codable {
    let categories: [MealCategory]
}
