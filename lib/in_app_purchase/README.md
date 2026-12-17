# in_app_purchase (Android & iOS Setup + Usage Guide)

Step-by-step documentation for integrating [`in_app_purchase`](https://pub.dev/packages/in_app_purchase) on Android (Google Play Billing) and iOS (Apple StoreKit) — documentation only, no Dart code added to the app.

## Platform Guides

- [ANDROID.md](ANDROID.md) — Google Play Console, Billing permission, products/subscriptions & testing
- [IOS.md](IOS.md) — App Store Connect, Xcode StoreKit capability, Sandbox & `.storekit` testing

---

## 1. Install Package

```bash
flutter pub add in_app_purchase
```

---

## 2. How `in_app_purchase` Works (Step by Step)

1. **Check Store Availability**: Call `InAppPurchase.instance.isAvailable()`.
2. **Listen to `purchaseStream` Immediately**: Subscribe in `initState()` (before querying or buying) so pending, restored, or interrupted purchases are never missed.
3. **Query Products**: Fetch store metadata (`ProductDetails`) by product IDs using `queryProductDetails(ids)`.
4. **Start a Purchase**:
   - **Non-Consumable / Subscription** (e.g., Remove Ads, Pro Plan): `buyNonConsumable(purchaseParam: ...)`
   - **Consumable** (e.g., Coins, Gems): `buyConsumable(purchaseParam: ...)`
5. **Verify & Deliver Entitlement**: On `PurchaseStatus.purchased` or `PurchaseStatus.restored`, verify the receipt on your backend (recommended) and unlock the feature.
6. **Complete Purchase (`completePurchase`)**: **Always** call `InAppPurchase.instance.completePurchase(purchase)` when `purchase.pendingCompletePurchase` is `true` — otherwise Google Play / Apple will automatically refund or re-deliver the purchase!
7. **Restore Purchases**: Provide a **Restore Purchases** button calling `InAppPurchase.instance.restorePurchases()` (required by Apple App Review).

---

## 3. Minimal Flutter Service Example

```dart
import 'dart:async';
import 'package:in_app_purchase/in_app_purchase.dart';

class IapService {
  final InAppPurchase _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _subscription;

  static const Set<String> _productIds = {
    'pro_upgrade',      // Non-consumable
    'coins_100',        // Consumable
    'monthly_premium',  // Subscription
  };

  Future<void> init({
    required void Function(PurchaseDetails purchase) onVerifiedPurchase,
    required void Function(String message) onError,
  }) async {
    final available = await _iap.isAvailable();
    if (!available) {
      onError('Store is not available on this device.');
      return;
    }

    _subscription = _iap.purchaseStream.listen(
      (purchases) async {
        for (final purchase in purchases) {
          switch (purchase.status) {
            case PurchaseStatus.pending:
              // Show loading indicator
              break;
            case PurchaseStatus.purchased:
            case PurchaseStatus.restored:
              // 1. Verify purchase.verificationData.serverVerificationData on backend
              onVerifiedPurchase(purchase);
              break;
            case PurchaseStatus.error:
              onError(purchase.error?.message ?? 'Purchase failed');
              break;
            case PurchaseStatus.canceled:
              break;
          }

          if (purchase.pendingCompletePurchase) {
            await _iap.completePurchase(purchase);
          }
        }
      },
      onError: (Object error) => onError(error.toString()),
    );
  }

  Future<List<ProductDetails>> loadProducts() async {
    final response = await _iap.queryProductDetails(_productIds);
    return response.productDetails;
  }

  Future<void> buyNonConsumable(ProductDetails product) async {
    final param = PurchaseParam(productDetails: product);
    await _iap.buyNonConsumable(purchaseParam: param);
  }

  Future<void> buyConsumable(ProductDetails product) async {
    final param = PurchaseParam(productDetails: product);
    await _iap.buyConsumable(purchaseParam: param);
  }

  Future<void> restorePurchases() => _iap.restorePurchases();

  Future<void> dispose() async {
    await _subscription?.cancel();
  }
}
```
