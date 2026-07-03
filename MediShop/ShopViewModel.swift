import SwiftUI
import Combine

// MARK: - App-wide state (mirror of the Android MediShopViewModel)

final class ShopViewModel: ObservableObject {
    @Published var userProfile = UserProfile()
    @Published var savedAddresses: [Address] = []
    @Published var cartItems: [CartItem] = [
        CartItem(product: sampleProducts[1], quantity: 1), // Amoxicillin
        CartItem(
            product: {
                var p = sampleProducts[0]
                p.name = "Ibuprofen 200mg"
                p.price = 4.24
                p.imageURL = ""
                return p
            }(),
            quantity: 2
        )
    ]

    // Profile
    func updateProfile(name: String, email: String, phone: String) {
        userProfile = UserProfile(name: name, email: email, phone: phone)
    }

    // Addresses
    func addAddress(_ address: Address) { savedAddresses.append(address) }
    func removeAddress(id: String) { savedAddresses.removeAll { $0.id == id } }

    // Cart
    var cartItemCount: Int { cartItems.reduce(0) { $0 + $1.quantity } }
    var subtotal: Double { cartItems.reduce(0) { $0 + $1.product.price * Double($1.quantity) } }
    var tax: Double { subtotal * 0.08 }
    var total: Double { subtotal + tax }

    func addToCart(_ product: Product, quantity: Int = 1) {
        if let idx = cartItems.firstIndex(where: { $0.product.id == product.id }) {
            cartItems[idx].quantity += quantity
        } else {
            cartItems.append(CartItem(product: product, quantity: quantity))
        }
    }

    func removeCartItem(productId: String) {
        cartItems.removeAll { $0.product.id == productId }
    }

    func updateCartItemQuantity(productId: String, quantity: Int) {
        guard quantity > 0 else { removeCartItem(productId: productId); return }
        if let idx = cartItems.firstIndex(where: { $0.product.id == productId }) {
            cartItems[idx].quantity = quantity
        }
    }

    func clearCart() { cartItems.removeAll() }
}
