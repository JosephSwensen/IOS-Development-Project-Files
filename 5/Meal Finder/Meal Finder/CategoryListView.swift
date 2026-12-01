//
//  CategoryListView.swift
//  Meal Finder
//
//  Created by Joseph Swensen on 12/1/26.
//

import SwiftUI

struct CategoryListView: View {
    @State private var categories: [MealCategory] = []
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(categories, id: \.idCategory) { category in
                    Text(category.strCategory)
                        .font(.headline)
                    Text(category.strCategoryDescription)
                        .font(.caption)
                        .lineLimit(2)
                }
            }
        }
        .navigationTitle("Categories")
        .task {
            let categoriesURL = URL(string: "https://www.themealdb.com/api/json/v1/1/categories.php")!
            do {
                let (data, response) = try await URLSession.shared.data(from: categoriesURL)
                guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else { return }

                let decoder = JSONDecoder()
                try decoder.decode(CategoryListResponse.self, from: data)
            } catch {
                print(error)
            }
        }
    }
}

#Preview {
    CategoryListView()
}
