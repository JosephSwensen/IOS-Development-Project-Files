//
//  ErrorView.swift
//  Restaurant
//

import SwiftUI

struct ErrorView: View {
    let message: String
    let tryAgainAction: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label("Something Went Wrong", systemImage: "wifi.exclamationmark")
        } description: {
            Text(message)
        } actions: {
            Button("Try Again") {
                tryAgainAction()
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    ErrorView(message: "Could not connect to the server.") {
        print("Try Again tapped")
    }
}
