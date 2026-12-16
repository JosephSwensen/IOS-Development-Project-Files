//
//  RestaurantApp.swift
//  Restaurant
//

import SwiftUI

@main
struct RestaurantApp: App {
    @State private var orderViewModel = OrderViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(orderViewModel)
        }
    }
}
