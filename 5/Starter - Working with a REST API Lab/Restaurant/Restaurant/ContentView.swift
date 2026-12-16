import SwiftUI

struct ContentView: View {
    @Environment(OrderViewModel.self) private var orderViewModel

    var body: some View {
        TabView {
            Tab("Menu", systemImage: "list.bullet") {
                CategoryListView(viewModel: CategoryListViewModel(menuService: orderViewModel.menuService))
            }

            Tab("Your Order", systemImage: "bag") {
                OrderView()
            }
            .badge(orderViewModel.orderItems.count)
        }
    }
}

#Preview {
    ContentView()
        .environment(OrderViewModel(menuService: FakeMenuService()))
}
