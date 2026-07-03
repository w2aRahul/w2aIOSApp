import SwiftUI

struct MainTabView: View {
    @EnvironmentObject private var router: AppRouter
    @EnvironmentObject private var vm: ShopViewModel

    var body: some View {
        TabView(selection: $router.selectedTab) {
            NavigationStack(path: $router.homePath) {
                HomeView()
                    .navigationDestination(for: Route.self) { RouteView(route: $0) }
            }
            .tabItem { Label("Home", systemImage: router.selectedTab == .home ? "house.fill" : "house") }
            .tag(Tab.home)

            NavigationStack(path: $router.cartPath) {
                CartView()
                    .navigationDestination(for: Route.self) { RouteView(route: $0) }
            }
            .tabItem { Label("Cart", systemImage: router.selectedTab == .cart ? "cart.fill" : "cart") }
            .badge(vm.cartItemCount)
            .tag(Tab.cart)

            NavigationStack(path: $router.ordersPath) {
                OrdersView()
                    .navigationDestination(for: Route.self) { RouteView(route: $0) }
            }
            .tabItem { Label("Orders", systemImage: router.selectedTab == .orders ? "doc.text.fill" : "doc.text") }
            .tag(Tab.orders)

            NavigationStack(path: $router.profilePath) {
                ProfileView()
                    .navigationDestination(for: Route.self) { RouteView(route: $0) }
            }
            .tabItem { Label("Profile", systemImage: router.selectedTab == .profile ? "person.fill" : "person") }
            .tag(Tab.profile)
        }
        .accessibilityIdentifier("app_bottom_nav")
    }
}

/// Shared mapping from a `Route` to its destination view, reused by every tab's stack.
struct RouteView: View {
    let route: Route

    var body: some View {
        switch route {
        case .productList(let category): ProductListView(initialCategory: category)
        case .productDetail(let id):      ProductDetailView(productId: id)
        case .checkout:                   CheckoutView()
        case .orderConfirmation:          OrderConfirmationView()
        case .orderDetails(let id):       OrderDetailsView(orderId: id)
        case .editProfile:                EditProfileView()
        case .deliveryAddresses:          DeliveryAddressesView()
        case .settings:                   SettingsView()
        case .hydration:                  HydrationView()
        }
    }
}
