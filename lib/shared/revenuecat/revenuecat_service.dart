import 'package:purchases_flutter/purchases_flutter.dart';
import '../../core/config/app_config.dart';

class RevenueCatService {
  static RevenueCatService? _instance;
  
  RevenueCatService._internal();

  static RevenueCatService get instance {
    _instance ??= RevenueCatService._internal();
    return _instance!;
  }

  static Future<void> initialize() async {
    await Purchases.configure(PurchasesConfiguration(AppConfig.instance.revenueCatApiKey));
  }

  Future<CustomerInfo> getCustomerInfo() async {
    return await Purchases.getCustomerInfo();
  }

  Future<Offerings> getOfferings() async {
    try {
      return await Purchases.getOfferings();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> purchasePackage(Package package) async {
    try {
      await Purchases.purchasePackage(package);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> isPremiumActive() async {
    final customerInfo = await getCustomerInfo();
    return customerInfo.entitlements.all['premium']?.isActive ?? false;
  }
}
