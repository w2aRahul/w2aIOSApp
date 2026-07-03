import SwiftUI

struct DeliveryAddressesView: View {
    @EnvironmentObject private var vm: ShopViewModel
    @State private var showAddDialog = false

    var body: some View {
        Group {
            if vm.savedAddresses.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "mappin.circle.fill").font(.system(size: 60)).foregroundStyle(MD.outlineVariant)
                    Text("No delivery addresses saved").font(.headline).foregroundStyle(MD.onSurfaceVariant)
                    Button { showAddDialog = true } label: {
                        Text("Add New Address").fontWeight(.semibold)
                            .padding(.horizontal, 24).frame(height: 48)
                            .background(MD.primary, in: Capsule()).foregroundStyle(MD.onPrimary)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(vm.savedAddresses) { address in
                            SurfaceCard(cornerRadius: Radius.md) {
                                HStack(alignment: .top) {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(address.fullName).font(.headline).fontWeight(.bold).foregroundStyle(MD.onSurface)
                                        Text(address.houseInfo).font(.subheadline).foregroundStyle(MD.onSurface)
                                        Text("\(address.city), \(address.state) \(address.pincode)")
                                            .font(.subheadline).foregroundStyle(MD.onSurface)
                                        Text("Phone: \(address.mobileNumber)").font(.caption)
                                            .foregroundStyle(MD.onSurfaceVariant).padding(.top, 4)
                                    }
                                    Spacer()
                                    Button { vm.removeAddress(id: address.id) } label: {
                                        Image(systemName: "trash.fill").foregroundStyle(MD.error)
                                    }
                                }
                                .padding(16)
                            }
                        }
                    }
                    .padding(16)
                }
            }
        }
        .background(MD.background)
        .navigationTitle("Delivery Addresses")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { showAddDialog = true } label: { Image(systemName: "plus").foregroundStyle(MD.onSurface) }
            }
        }
        .sheet(isPresented: $showAddDialog) {
            AddAddressSheet { address in
                vm.addAddress(address)
                showAddDialog = false
            } onCancel: {
                showAddDialog = false
            }
        }
    }
}

struct AddAddressSheet: View {
    let onAdd: (Address) -> Void
    let onCancel: () -> Void

    @State private var fullName = ""
    @State private var mobile = ""
    @State private var house = ""
    @State private var city = ""
    @State private var state = ""
    @State private var pin = ""

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    TextField("Full Name", text: $fullName).roundedField()
                        .accessibilityIdentifier("address_name_input")
                    TextField("Mobile Number", text: $mobile).roundedField().keyboardType(.phonePad)
                        .accessibilityIdentifier("address_mobile_input")
                    TextField("Flat/House No, Building", text: $house).roundedField()
                        .accessibilityIdentifier("address_house_input")
                    TextField("Town/City", text: $city).roundedField()
                        .accessibilityIdentifier("address_city_input")
                    HStack(spacing: 8) {
                        TextField("State", text: $state).roundedField()
                            .accessibilityIdentifier("address_state_input")
                        TextField("Pincode", text: $pin).roundedField().keyboardType(.numberPad)
                            .accessibilityIdentifier("address_pincode_input")
                    }
                }
                .padding(16)
            }
            .background(MD.background)
            .navigationTitle("Add Delivery Address")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", action: onCancel).accessibilityIdentifier("address_cancel_button")
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        onAdd(Address(fullName: fullName, mobileNumber: mobile, houseInfo: house,
                                      city: city, state: state, pincode: pin))
                    }
                    .accessibilityIdentifier("address_save_button")
                }
            }
        }
    }
}
