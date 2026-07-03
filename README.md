# MediShop iOS (by Way2Automation)

A native **SwiftUI** port of the [w2aAndroidApp](https://github.com/w2aRahul/w2aAndroidApp)
"MediShop" pharmacy app, built for teaching **Appium / MobileWright** mobile test automation
on iOS. It mirrors the Android app screen-for-screen and — importantly — **reuses the exact same
element identifiers**, so the same locators work across both platforms.

## Requirements
- macOS with **Xcode 15.3+**
- iOS **16.0+** device or simulator

## Open & run (Simulator)
```bash
open MediShop.xcodeproj
```
Pick an iPhone simulator and press **⌘R**. No dependencies, no CocoaPods/SPM — pure SwiftUI.

## Install on a physical iPhone/iPad
Direct device install requires **your own** Apple signing identity (it cannot be pre-baked):

1. Open `MediShop.xcodeproj` in Xcode.
2. Select the **MediShop** target → **Signing & Capabilities**.
3. Tick **Automatically manage signing** and choose your **Team**
   (a free Apple ID works for on-device testing).
4. Change the **Bundle Identifier** if `com.way2automation.medishop` is taken
   (e.g. `com.<yourname>.medishop`).
5. Connect the device, select it as the run destination, press **⌘R**.
6. On the device: **Settings → General → VPN & Device Management → trust** your developer profile.

> Free Apple IDs expire the build after 7 days; a paid Apple Developer account removes that limit
> and lets you distribute via TestFlight / ad-hoc `.ipa`.

## Login
| Field | Value |
|-------|-------|
| Email | `trainer@way2automation.com` |
| Password | `way2automation` |

## Test launch arguments (handy for automation setup)
| Argument | Effect |
|----------|--------|
| `-startAuthenticated` | Skip splash + login, open straight into the app |
| `-skipSplash` | Skip splash, go to the login screen |
| `-startTab cart\|orders\|profile` | Open directly on that tab |

Example (Appium `processArguments` / `xcrun simctl launch <udid> com.way2automation.medishop -startAuthenticated`).

## Element identifiers (accessibilityIdentifier)
These match the Android `testTag`s one-to-one.

| Screen | Identifier |
|--------|-----------|
| Login | `email_id`, `password_id`, `remember_me_checkbox`, `forgot_password_button`, `signin_button`, `login_register_link` |
| Sign Up | `signup_name_input`, `email_id`, `signup_mobile_input`, `signup_password_input`, `signup_confirm_password_input`, `signup_button`, `signup_signin_link` |
| Home | `home_search_bar`, `home_hydration_review_button` |
| Product List | `email_id` (search field), `list_id` (category chips) |
| Product Detail | `product_detail_add_to_cart_button` |
| Cart | `cart_checkout_button` |
| Checkout | `checkout_name_input`, `checkout_mobile_input`, `checkout_house_input`, `checkout_city_input`, `checkout_state_input`, `checkout_pincode_input`, `checkout_place_order_button` |
| Profile / Edit | `email_id`, `edit_profile_name_input`, `edit_profile_phone_input`, `edit_profile_save_button` |
| Add Address | `address_name_input`, `address_mobile_input`, `address_house_input`, `address_city_input`, `address_state_input`, `address_pincode_input`, `address_save_button`, `address_cancel_button` |
| Tab bar | `app_bottom_nav` |

## Screens
Splash · Login · Sign Up · Home · Product List · Product Detail · Cart · Checkout ·
Order Confirmation · Orders · Order Details · Profile · Edit Profile · Delivery Addresses ·
Settings · Hydration tracker.

## Project layout
```
MediShop.xcodeproj
MediShop/
  MediShopApp.swift        app entry
  Navigation.swift         routes, tabs, session/router state
  MainTabView.swift        4-tab shell + route mapping
  Models.swift             Product/Order/… + sample data
  ShopViewModel.swift      cart / profile / address state
  Theme.swift              Material-3 palette (light+dark), shapes
  Components.swift, ProductCards.swift
  <Screen>View.swift       one file per screen
  Assets.xcassets
```
