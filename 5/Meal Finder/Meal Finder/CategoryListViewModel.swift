//
//  CategoryListViewModel.swift
//  Meal Finder
//
//  Created by Joseph Swensen on 12/2/26.
//
import Foundation
import Observation

@Observable
class CategoryListViewModel {
    var state: CategoryListState = .loading

    func loadCategories() async {
        state = .loading
        guard let categoriesURL = URL(string: "https://www.themealdb.com/api/json/v1/1/categories.php") else {
            state = .failed("Invalid categories URL.")
            return
        }

        do {
            let (data, response) = try await URLSession.shared.data(from: categoriesURL)
            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode != 200 {
                throw NetworkError.badStatusCode(httpResponse.statusCode)
            }

            let categoryResponse = try JSONDecoder().decode(CategoryListResponse.self, from: data)
            state = .loaded(categoryResponse.categories)
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
