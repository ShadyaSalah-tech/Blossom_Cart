class CartResponse {
  final String cartId;
  final List<CartItemApi> cartItems;

  CartResponse({
    required this.cartId,
    required this.cartItems,
  });

  factory CartResponse.fromJson(Map<String, dynamic> json) {
    return CartResponse(
      cartId: json['cartId'] ?? '',
      cartItems: (json['cartItems'] as List? ?? [])
          .map((item) => CartItemApi.fromJson(item))
          .toList(),
    );
  }

  double get subtotal => cartItems.fold(0, (sum, item) => sum + item.totalPrice);
}

class CartItemApi {
  final String itemId;
  final String productId;
  final String productName;
  final String productCoverUrl;
  final int productStock;
  final double weightInGrams;
  final int quantity;
  final double discountPercentage;
  final double basePricePerUnit;
  final double finalPricePerUnit;
  final double totalPrice;

  CartItemApi({
    required this.itemId,
    required this.productId,
    required this.productName,
    required this.productCoverUrl,
    required this.productStock,
    required this.weightInGrams,
    required this.quantity,
    required this.discountPercentage,
    required this.basePricePerUnit,
    required this.finalPricePerUnit,
    required this.totalPrice,
  });

  factory CartItemApi.fromJson(Map<String, dynamic> json) {
    return CartItemApi(
      itemId: json['itemId'] ?? '',
      productId: json['productId'] ?? '',
      productName: json['productName'] ?? '',
      productCoverUrl: json['productCoverUrl'] ?? '',
      productStock: json['productStock'] ?? 0,
      weightInGrams: (json['weightInGrams'] ?? 0).toDouble(),
      quantity: json['quantity'] ?? 0,
      discountPercentage: (json['discountPercentage'] ?? 0).toDouble(),
      basePricePerUnit: (json['basePricePerUnit'] ?? 0).toDouble(),
      finalPricePerUnit: (json['finalPricePerUnit'] ?? 0).toDouble(),
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
    );
  }
}
class ProductResponse {
  final List<ProductApi> items;
  final int totalCount;

  ProductResponse({required this.items, required this.totalCount});

  factory ProductResponse.fromJson(Map<String, dynamic> json) {
    return ProductResponse(
      items: (json['items'] as List? ?? [])
          .map((item) => ProductApi.fromJson(item))
          .toList(),
      totalCount: json['totalCount'] ?? 0,
    );
  }
}

class ProductApi {
  final String id;
  final String name;
  final String? description;
  final double price;
  final String coverUrl;

  ProductApi({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    required this.coverUrl,
  });

  factory ProductApi.fromJson(Map<String, dynamic> json) {
    return ProductApi(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'],
      price: (json['price'] ?? 0).toDouble(),
      coverUrl: json['coverUrl'] ?? '',
    );
  }
}
