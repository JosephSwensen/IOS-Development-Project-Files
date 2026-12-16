import SwiftUI

struct OrderView: View {
    @Environment(OrderViewModel.self) private var orderViewModel
    @State private var showingSubmissionAlert = false

    var body: some View {
        NavigationStack {
            VStack {
                List {
                    ForEach(orderViewModel.orderRows) { row in
                        MenuItemRow(menuItem: row.menuItem)
                    }
                    .onDelete { offsets in
                        orderViewModel.orderItems.remove(atOffsets: offsets)
                    }
                    .deleteDisabled(orderViewModel.isSubmitting)
                }
                .overlay {
                    if orderViewModel.orderItems.isEmpty {
                        Text("Your order is empty")
                            .foregroundStyle(.secondary)
                    }
                }

                HStack {
                    Text("Total")
                    Spacer()
                    Text(orderViewModel.total.formatted(.currency(code: "usd")))
                }
                .font(.headline)
                .padding()
            }
            .navigationTitle("Your Order")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Submit") {
                        Task {
                            await orderViewModel.submitOrder()
                            showingSubmissionAlert = true
                        }
                    }
                    .disabled(orderViewModel.orderItems.isEmpty || orderViewModel.isSubmitting)
                }
            }
            .alert(orderViewModel.errorMessage == nil ? "Order Submitted" : "Unable to Submit Order",
                   isPresented: $showingSubmissionAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                if let errorMessage = orderViewModel.errorMessage {
                    Text(errorMessage)
                } else if let prepTime = orderViewModel.prepTime {
                    Text("Thank you for your order! Your wait time is about \(prepTime) minutes.")
                }
            }
        }
    }
}

#Preview("Sample Order") {
    let viewModel = OrderViewModel(menuService: FakeMenuService())
    viewModel.orderItems = Array(FakeMenuService.sampleItems.prefix(2))
    return OrderView()
        .environment(viewModel)
}
