import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var router: AppRouter
    @EnvironmentObject private var vm: ShopViewModel

    private let categories: [(String, String, String)] = [
        ("Fever", "thermometer.medium", "Fever"),
        ("Pharmacy", "pills.fill", "Pharmacy"),
        ("Diabetes", "drop.fill", "Diabetes"),
        ("Heart", "heart.fill", "Heart")
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                // Search bar (fake — navigates to product list)
                Button {
                    router.homePath.append(.productList(category: ""))
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: "magnifyingglass").foregroundStyle(MD.onSurfaceVariant)
                        Text("Search medicines, symptoms...")
                            .foregroundStyle(MD.onSurfaceVariant)
                        Spacer()
                    }
                    .padding(.horizontal, 20).frame(height: 56)
                    .background(MD.surfaceVariant, in: Capsule())
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("home_search_bar")

                sectionHeader("Categories") { router.homePath.append(.productList(category: "")) }
                    .padding(.top, 28)

                HStack {
                    ForEach(categories, id: \.0) { item in
                        Spacer(minLength: 0)
                        CategoryItem(title: item.0, systemName: item.1) {
                            router.homePath.append(.productList(category: item.2))
                        }
                        Spacer(minLength: 0)
                    }
                }
                .padding(.top, 16)

                // Today's Focus banner
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Today's Focus").font(.subheadline).foregroundStyle(MD.onPrimaryContainer)
                        Text("Hydration limits").font(.title3).fontWeight(.bold)
                            .foregroundStyle(MD.onPrimaryContainer)
                        Button {
                            router.homePath.append(.hydration)
                        } label: {
                            Text("Review").fontWeight(.semibold)
                                .padding(.horizontal, 20).padding(.vertical, 10)
                                .background(MD.primary, in: Capsule())
                                .foregroundStyle(MD.onPrimary)
                        }
                        .buttonStyle(.plain)
                        .accessibilityIdentifier("home_hydration_review_button")
                        .padding(.top, 6)
                    }
                    Spacer()
                    Image(systemName: "drop.fill").font(.system(size: 56)).foregroundStyle(MD.primary)
                }
                .padding(24)
                .background(MD.primaryContainer, in: RoundedRectangle(cornerRadius: Radius.xl, style: .continuous))
                .padding(.top, 32)

                sectionHeader("Popular Medicines") { router.homePath.append(.productList(category: "")) }
                    .padding(.top, 32)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        ForEach(sampleProducts) { product in
                            ProductCardLinear(
                                product: product,
                                onOpen: { router.homePath.append(.productDetail(id: product.id)) },
                                onAdd: { vm.addToCart(product) }
                            )
                        }
                    }
                    .padding(.vertical, 4)
                }
                .padding(.top, 16)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
        }
        .background(MD.background)
        .navigationTitle("")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                VStack(alignment: .leading, spacing: 0) {
                    Text("Good Morning,").font(.subheadline).foregroundStyle(MD.onSurfaceVariant)
                    Text(vm.userProfile.name).font(.headline).foregroundStyle(MD.onSurface)
                }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button { router.homePath.append(.productList(category: "")) } label: {
                    Image(systemName: "bell").foregroundStyle(MD.onSurfaceVariant)
                }
            }
        }
    }

    private func sectionHeader(_ title: String, seeAll: @escaping () -> Void) -> some View {
        HStack {
            Text(title).font(.title3).fontWeight(.semibold).foregroundStyle(MD.onSurface)
            Spacer()
            Button("See All", action: seeAll)
                .font(.subheadline).fontWeight(.medium)
        }
    }
}

struct CategoryItem: View {
    let title: String
    let systemName: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: systemName)
                    .font(.system(size: 26))
                    .foregroundStyle(MD.primary)
                    .frame(width: 64, height: 64)
                    .background(MD.surface, in: RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: Radius.lg, style: .continuous)
                            .stroke(MD.outlineVariant, lineWidth: 1)
                    )
                    .shadow(color: .black.opacity(0.05), radius: 2, y: 1)
                Text(title).font(.caption).fontWeight(.medium).foregroundStyle(MD.onSurface)
            }
        }
        .buttonStyle(.plain)
    }
}
