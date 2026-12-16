//
//  MenuItemDetailView.swift
//  Restaurant
//

import SwiftUI

struct MenuItemDetailView: View {
    let menuItem: MenuItem

    @Environment(OrderViewModel.self) private var orderViewModel

    var body: some View {
        VStack {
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
                .frame(maxWidth: .infinity)
                .frame(height: 250)

            HStack {
                Text(menuItem.name)
                    .font(.title)
                    .bold()

                Spacer()

                Text(menuItem.price.formatted(.currency(code: "usd")))
                    .font(.title2)
            }

            Text(menuItem.detailText)
                .frame(maxWidth: .infinity, alignment: .leading)

            Spacer()

            Button {
                orderViewModel.orderItems.append(menuItem)
            } label: {
                Text("Add to Order")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .disabled(orderViewModel.isSubmitting)
        }
        .padding()
        .navigationTitle(menuItem.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        MenuItemDetailView(menuItem: .sample)
            .environment(OrderViewModel())
    }
}
