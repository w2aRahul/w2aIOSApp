import SwiftUI

struct ProductListView: View {
    @EnvironmentObject private var router: AppRouter
    @EnvironmentObject private var vm: ShopViewModel

    let initialCategory: String
    @State private var searchQuery = ""
    @State private var selectedCategory: String

    private let categories = ["All", "Fever", "Pharmacy", "Diabetes", "Heart", "Pain Relief",
                              "Allergy", "Digestion", "Antibiotic", "Supplement", "Cardiology"]
    private let columns = [GridItem(.flexible(), spacing: 16), GridItem(.flexible(), spacing: 16)]

    init(initialCategory: String) {
        self.initialCategory = initialCategory
        _selectedCategory = State(initialValue: initialCategory.isEmpty ? "All" : initialCategory)
    }

    private var filtered: [Product] {
        sampleProducts.filter { product in
            let matchesCategory = selectedCategory == "All" ||
                product.category.caseInsensitiveCompare(selectedCategory) == .orderedSame
            let matchesSearch = searchQuery.isEmpty ||
                product.name.localizedCaseInsensitiveContains(searchQuery) ||
                product.description.localizedCaseInsensitiveContains(searchQuery)
            return matchesCategory && matchesSearch
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 16) {
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass").foregroundStyle(MD.onSurfaceVariant)
                    TextField("Search medicines, formulas...", text: $searchQuery)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .accessibilityIdentifier("email_id")
                }
                .padding(.horizontal, 20).frame(height: 56)
                .background(MD.surfaceVariant, in: Capsule())

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(categories, id: \.self) { category in
                            let selected = selectedCategory == category
                            Button {
                                selectedCategory = category
                            } label: {
                                Text(category)
                                    .font(.subheadline)
                                    .padding(.horizontal, 16).padding(.vertical, 8)
                                    .background(selected ? MD.primaryContainer : MD.surface, in: Capsule())
                                    .overlay(Capsule().stroke(MD.outlineVariant, lineWidth: selected ? 0 : 1))
                                    .foregroundStyle(selected ? MD.onPrimaryContainer : MD.onSurface)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .accessibilityIdentifier("list_id")
            }
            .padding(.horizontal, 16).padding(.vertical, 8)

            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(filtered) { product in
                        ProductCardGrid(
                            product: product,
                            onOpen: { router.homePath.append(.productDetail(id: product.id)) },
                            onAdd: { vm.addToCart(product) }
                        )
                    }
                }
                .padding(16)
            }
        }
        .background(MD.background)
        .navigationTitle("Search Medicines")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { } label: { Image(systemName: "slider.horizontal.3").foregroundStyle(MD.onSurface) }
            }
        }
    }
}
