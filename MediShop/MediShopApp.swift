import SwiftUI

@main
struct MediShopApp: App {
    @StateObject private var vm = ShopViewModel()
    @StateObject private var session = SessionState()
    @StateObject private var router = AppRouter()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(vm)
                .environmentObject(session)
                .environmentObject(router)
                .tint(MD.primary)
        }
    }
}

struct RootView: View {
    @EnvironmentObject private var session: SessionState

    var body: some View {
        switch session.phase {
        case .splash:
            SplashView()
        case .auth:
            NavigationStack {
                LoginView()
            }
        case .main:
            MainTabView()
        }
    }
}
