import SwiftUI

// MARK: - Push destinations used inside each tab's NavigationStack

enum Route: Hashable {
    case productList(category: String)
    case productDetail(id: String)
    case checkout
    case orderConfirmation
    case orderDetails(id: String)
    case editProfile
    case deliveryAddresses
    case settings
    case hydration
}

enum Tab: Hashable {
    case home, cart, orders, profile
}

// MARK: - Top-level app phase (splash -> auth -> main)

final class SessionState: ObservableObject {
    enum Phase { case splash, auth, main }
    @Published var phase: Phase

    init() {
        // Test hook: launch with `-startAuthenticated` (or `-skipSplash`) to jump
        // straight into the app / login, handy for Appium & MobileWright setup.
        let args = CommandLine.arguments
        if args.contains("-startAuthenticated") {
            phase = .main
        } else if args.contains("-skipSplash") {
            phase = .auth
        } else {
            phase = .splash
        }
    }
}

// MARK: - Router: selected tab + per-tab navigation paths

final class AppRouter: ObservableObject {
    @Published var selectedTab: Tab

    init() {
        // Test hook: `-startTab cart|orders|profile` opens directly on that tab.
        let args = CommandLine.arguments
        if let i = args.firstIndex(of: "-startTab"), i + 1 < args.count {
            switch args[i + 1] {
            case "cart": selectedTab = .cart
            case "orders": selectedTab = .orders
            case "profile": selectedTab = .profile
            default: selectedTab = .home
            }
        } else {
            selectedTab = .home
        }
    }

    @Published var homePath: [Route] = []
    @Published var cartPath: [Route] = []
    @Published var ordersPath: [Route] = []
    @Published var profilePath: [Route] = []

    func goToCart() { selectedTab = .cart }

    func goToOrders() {
        cartPath = []
        selectedTab = .orders
    }

    func returnHome() {
        homePath = []
        cartPath = []
        ordersPath = []
        profilePath = []
        selectedTab = .home
    }
}
