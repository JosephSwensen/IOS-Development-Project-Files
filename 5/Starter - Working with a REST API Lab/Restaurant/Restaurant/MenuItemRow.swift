//
//  MenuItemRow.swift
//  Restaurant
//

import SwiftUI

struct MenuItemRow: View {
    let menuItem: MenuItem

    var body: some View {
        HStack {
            AsyncImage(url: menuItem.imageURL) { phase in
                if let image = phase.image {
                    image
                        .resizable()
                        .scaledToFit()
                } else {
                    Image(systemName: "photo.on.rectangle")
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(.secondary)
                }
            }
                .frame(width: 60, height: 60)

            Text(menuItem.name)

            Spacer()

            Text(menuItem.price.formatted(.currency(code: "usd")))
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    List {
        MenuItemRow(menuItem: .sample)
    }
}
