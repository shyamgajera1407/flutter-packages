# Android Setup Guide (`in_app_purchase` — Google Play Billing)

Follow these steps to configure and test In-App Purchases and Subscriptions on Android.

---

## 1. AndroidManifest & Gradle Setup

The `in_app_purchase` plugin automatically merges `com.android.vending.BILLING` via its manifest, or you can declare it explicitly in `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="com.android.vending.BILLING" />
```

Make sure your app uses a real package ID in `android/app/build.gradle.kts`:

```kotlin
defaultConfig {
    applicationId = "com.yourcompany.yourapp"
    minSdk = 23
    targetSdk = 35
}
```

---

## 2. Google Play Console Setup

1. Open [Google Play Console](https://play.google.com/console) and create your app.
2. **Upload at least one signed App Bundle (`.aab`)** to the **Internal testing** track (Google Play Billing will not return products until a signed build with the `BILLING` permission is uploaded).
3. Create your products:
   - **One-time products**: **Monetize with Play -> Products -> In-app products -> Create product** (e.g., `pro_upgrade`, `coins_100`).
   - **Subscriptions**: **Monetize with Play -> Products -> Subscriptions -> Create subscription** (e.g., `monthly_premium`) and add a **Base plan** (activate the base plan!).
4. Ensure every product status is **Active**.

---

## 3. Add License Testers

1. In Play Console, go to **Setup -> License testing**.
2. Add the Gmail accounts you will use on your test device.
3. Also add those same Gmail accounts to your **Internal testing** track testers list, and accept the opt-in URL on the test device.

---

## 4. How Testing Works on Android

- **Must test on a real device (or Play Store emulator)** signed into a License Tester Google account — `isAvailable()` or `queryProductDetails()` will fail on devices without Google Play Services.
- Use a **signed release/profile build** (or debug build whose `applicationId` and signing key match Play Console's upload key).
- Test purchases are **not charged** for License Testers; Google Play shows a test card option (*Test card, always approves* / *Test card, always declines*).
- For **Consumables** (`buyConsumable`), calling `completePurchase` acknowledges & consumes automatically (`autoConsume: true` by default in `in_app_purchase`).
- For **Non-Consumables & Subscriptions**, failing to call `completePurchase()` causes Google Play to **refund the purchase after 3 days**.

---

## 5. Server Receipt Verification (Recommended for Production)

Send `purchase.verificationData.serverVerificationData` (the Google Play **purchaseToken**) along with `purchase.productID` to your backend, and verify it using the **Google Play Developer API** (`purchases.products.get` or `purchases.subscriptionsv2.get`).
