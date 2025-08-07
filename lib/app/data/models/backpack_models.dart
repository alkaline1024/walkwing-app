import 'package:flutter/foundation.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';

/// Backpack item model representing a user's purchased item
@immutable
class BackpackItemModel {
  const BackpackItemModel({
    required this.id,
    required this.itemName,
    required this.itemDescription,
    required this.price,
    required this.carbonPrice,
    required this.shopName,
    required this.shopId,
    required this.purchaseDate,
    required this.isRedeemed,
    required this.redeemMethod,
    required this.shippingStatus,
    this.imageUrl,
    this.redeemedBy,
    this.redeemedDate,
  });

  /// Convert from API UserShopItem model
  factory BackpackItemModel.fromApiModel(UserShopItem apiModel) {
    return BackpackItemModel(
      id: apiModel.id,
      itemName: _getLocalizedName(apiModel.shopItemSnapshot.name),
      itemDescription: _getLocalizedName(apiModel.shopItemSnapshot.description),
      price: apiModel.shopItemSnapshot.price,
      carbonPrice: apiModel.shopItemSnapshot.carbonPrice,
      shopName: 'Shop ${apiModel.shop.attr}', // Using attr as shop ID for now
      shopId: apiModel.shop.attr,
      purchaseDate: apiModel.createdDate,
      isRedeemed: apiModel.redeemed,
      redeemMethod: _determineRedeemMethod(apiModel),
      shippingStatus: _determineShippingStatus(apiModel),
      imageUrl: '', // API doesn't provide image URL
      redeemedBy: apiModel.redeemedBy?.toString(),
      redeemedDate: apiModel.redeemedDate != null
          ? DateTime.tryParse(apiModel.redeemedDate.toString())
          : null,
    );
  }

  /// Safe factory method that handles potential null values from API
  factory BackpackItemModel.fromJsonSafe(Map<String, dynamic> json) {
    try {
      return BackpackItemModel(
        id: json['id']?.toString() ?? '',
        itemName: json['item_name']?.toString() ?? 'Unknown Item',
        itemDescription:
            json['item_description']?.toString() ?? 'No description available',
        price: (json['price'] as num?)?.toInt() ?? 0,
        carbonPrice: (json['carbon_price'] as num?)?.toDouble() ?? 0.0,
        shopName: json['shop_name']?.toString() ?? 'Unknown Shop',
        shopId: json['shop_id']?.toString() ?? '',
        purchaseDate: json['purchase_date'] != null
            ? DateTime.tryParse(json['purchase_date'].toString()) ??
                DateTime.now()
            : DateTime.now(),
        isRedeemed: json['is_redeemed'] as bool? ?? false,
        redeemMethod: json['redeem_method']?.toString() ?? 'Unknown',
        shippingStatus: json['shipping_status']?.toString() ?? 'Unknown',
        imageUrl: json['image_url']?.toString(),
        redeemedBy: json['redeemed_by']?.toString(),
        redeemedDate: json['redeemed_date'] != null
            ? DateTime.tryParse(json['redeemed_date'].toString())
            : null,
      );
    } catch (e) {
      // Return a default item if parsing fails
      return BackpackItemModel(
        id: 'error-${DateTime.now().millisecondsSinceEpoch}',
        itemName: 'Error loading item',
        itemDescription: 'Failed to load item details',
        price: 0,
        carbonPrice: 0,
        shopName: 'Unknown Shop',
        shopId: '',
        purchaseDate: DateTime.now(),
        isRedeemed: false,
        redeemMethod: 'Unknown',
        shippingStatus: 'Unknown',
      );
    }
  }

  final String id;
  final String itemName;
  final String itemDescription;
  final int price;
  final double carbonPrice;
  final String shopName;
  final String shopId;
  final DateTime purchaseDate;
  final bool isRedeemed;
  final String redeemMethod;
  final String shippingStatus;
  final String? imageUrl;
  final String? redeemedBy;
  final DateTime? redeemedDate;

  /// Create a copy with updated fields
  BackpackItemModel copyWith({
    String? id,
    String? itemName,
    String? itemDescription,
    int? price,
    double? carbonPrice,
    String? shopName,
    String? shopId,
    DateTime? purchaseDate,
    bool? isRedeemed,
    String? redeemMethod,
    String? shippingStatus,
    String? imageUrl,
    String? redeemedBy,
    DateTime? redeemedDate,
  }) {
    return BackpackItemModel(
      id: id ?? this.id,
      itemName: itemName ?? this.itemName,
      itemDescription: itemDescription ?? this.itemDescription,
      price: price ?? this.price,
      carbonPrice: carbonPrice ?? this.carbonPrice,
      shopName: shopName ?? this.shopName,
      shopId: shopId ?? this.shopId,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      isRedeemed: isRedeemed ?? this.isRedeemed,
      redeemMethod: redeemMethod ?? this.redeemMethod,
      shippingStatus: shippingStatus ?? this.shippingStatus,
      imageUrl: imageUrl ?? this.imageUrl,
      redeemedBy: redeemedBy ?? this.redeemedBy,
      redeemedDate: redeemedDate ?? this.redeemedDate,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BackpackItemModel &&
        other.id == id &&
        other.itemName == itemName &&
        other.itemDescription == itemDescription &&
        other.price == price &&
        other.carbonPrice == carbonPrice &&
        other.shopName == shopName &&
        other.shopId == shopId &&
        other.purchaseDate == purchaseDate &&
        other.isRedeemed == isRedeemed &&
        other.redeemMethod == redeemMethod &&
        other.shippingStatus == shippingStatus &&
        other.imageUrl == imageUrl &&
        other.redeemedBy == redeemedBy &&
        other.redeemedDate == redeemedDate;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      itemName,
      itemDescription,
      price,
      carbonPrice,
      shopName,
      shopId,
      purchaseDate,
      isRedeemed,
      redeemMethod,
      shippingStatus,
      imageUrl,
      redeemedBy,
      redeemedDate,
    );
  }

  @override
  String toString() {
    return 'BackpackItemModel(id: $id, itemName: $itemName, price: $price, shopName: $shopName, isRedeemed: $isRedeemed)';
  }
}

/// Helper function to get localized name from Object
String _getLocalizedName(Object name) {
  if (name is Map<String, dynamic>) {
    // Try to get English name first, then any available language
    return name['en']?.toString() ?? name.values.first?.toString() ?? 'Unknown';
  }
  return name.toString();
}

/// Determine redeem method based on item properties
String _determineRedeemMethod(UserShopItem item) {
  // This logic should be based on business rules
  // For now, using a simple heuristic
  if (item.redeemed) {
    return 'Redeemed';
  }

  // You might want to add more logic here based on item type
  // For example, checking if it's a digital item vs physical item
  return 'Redeem by yourself';
}

/// Determine shipping status based on item properties
String _determineShippingStatus(UserShopItem item) {
  if (item.redeemed) {
    return 'Shipped';
  }

  // This should be based on actual shipping logic
  // For now, returning a default status
  return 'Pending';
}

/// Redeem method enum
enum RedeemMethod {
  self('Redeem by yourself'),
  staff('Redeem by staff'),
  shipping('Unredeemable (Shippable Items)'),
  digital('Digital Item');

  const RedeemMethod(this.displayName);
  final String displayName;
}

/// Shipping status enum
enum ShippingStatus {
  pending('Pending'),
  processing('Processing'),
  shipped('Shipped'),
  delivered('Delivered'),
  cancelled('Cancelled');

  const ShippingStatus(this.displayName);
  final String displayName;
}
