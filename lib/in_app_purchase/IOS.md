# iOS Setup Guide (`in_app_purchase` — Apple StoreKit)

Follow these steps to configure and test In-App Purchases and Subscriptions on iOS.

---

## 1. Enable In-App Purchase Capability in Xcode

1. Open `ios/Runner.xcworkspace` in **Xcode**.
2. Select the **Runner** target -> **Signing & Capabilities**.
3. Set your **Team** and unique **Bundle Identifier** (e.g., `com.yourcompany.yourapp`).
4. Click **+ Capability** and add **In-App Purchase**.

---

## 2. App Store Connect Setup

1. Open [App Store Connect](https://appstoreconnect.apple.com).
2. Accept the **Paid Applications Agreement** under **Business** (including bank & tax forms — products will NOT load from StoreKit until this agreement is **Active**).
3. Create your app matching your Xcode Bundle Identifier.
4. Add products under **Monetization**:
   - **In-App Purchases**: Create **Consumable** (e.g., `coins_100`) or **Non-Consumable** (e.g., `pro_upgrade`).
   - **Subscriptions**: Create a **Subscription Group** and add your **Auto-Renewable Subscription** (e.g., `monthly_premium`).
5. Fill in localization, pricing, and review screenshot so product status is **Ready to Submit**.

---

## 3. Two Ways to Test on iOS

### Option A: Local StoreKit Testing in Xcode (Fastest, No App Store Connect Needed)
1. In Xcode, choose **File -> New -> File -> StoreKit Configuration File** (e.g., `Products.storekit`).
2. Add your product IDs (`pro_upgrade`, `coins_100`, `monthly_premium`) inside `Products.storekit`.
3. Go to **Product -> Scheme -> Edit Scheme -> Run -> Options -> StoreKit Configuration** and select `Products.storekit`.
4. Run on the iOS Simulator or a real device — purchases succeed locally with zero Apple ID needed.

### Option B: Sandbox Testing on a Real iOS Device
1. In App Store Connect, go to **Users and Access -> Sandbox -> Testers** and create a Sandbox Apple ID.
2. On a physical iPhone, go to **Settings -> App Store -> Sandbox Account** (or sign in when prompted during purchase).
3. Run the app on the physical device (StoreKit Sandbox purchases do not work reliably on simulators without a `.storekit` file).

---

## 4. Apple App Review Requirements

- **Restore Purchases button is mandatory** if your app sells **Non-Consumables** or **Subscriptions**:
  ```dart
  await InAppPurchase.instance.restorePurchases();
  ```
- **Never skip `completePurchase(purchase)`**: Unfinished StoreKit transactions stay in the queue and replay on every app launch.
- **No external payment links** unless permitted by your region/App Store guidelines.

---

## 5. Server Receipt Verification (Recommended for Production)

Send `purchase.verificationData.serverVerificationData` (or transaction ID on StoreKit 2) to your backend and verify it with the **App Store Server API** before unlocking paid content.
