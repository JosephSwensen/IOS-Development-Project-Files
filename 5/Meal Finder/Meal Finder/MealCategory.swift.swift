//
//  MealCategory.swift.swift
//  Meal Finder
//
//  Created by Joseph Swensen on 12/1/26.
//

import SwiftUI

import Foundation

struct MealCategory: Codable {
    let idCategory: String
    let strCategory: String
    let strCategoryThumb: String
    let strCategoryDescription: String
}

struct CategoryListResponse: Codable {
    let categories: [MealCategory]
}
