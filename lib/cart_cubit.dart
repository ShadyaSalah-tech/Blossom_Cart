import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_model.dart';
import 'api_service.dart';
import 'api_models.dart';

class CartCubit extends Cubit<List<CartItem>> {
  final ApiService _apiService = ApiService();

  CartCubit() : super([]);

  Future<void> fetchCart() async {
    try {
      final response = await _apiService.getCart();
      final items = response.cartItems.map((apiItem) => _mapApiToModel(apiItem)).toList();
      emit(items);
    } catch (e) {
      // Handle error/empty
      emit([]);
    }
  }

  CartItem _mapApiToModel(CartItemApi apiItem) {
    return CartItem(
      id: apiItem.itemId,
      title: apiItem.productName,
      price: apiItem.finalPricePerUnit,
      imageUrl: apiItem.productCoverUrl,
      quantity: apiItem.quantity,
      // mrpPrice could be mapped if apiItem had it, assuming basePricePerUnit for demo
      mrpPrice: apiItem.basePricePerUnit, 
    );
  }

  Future<void> addItem(CartItem item) async {
    try {
      await _apiService.addItem(item.id, 1);
      await fetchCart();
    } catch (e) {
      // Handle error
    }
  }

  Future<void> incrementQuantity(String itemId) async {
    final item = state.firstWhere((i) => i.id == itemId);
    try {
      await _apiService.updateItemQuantity(itemId, item.quantity + 1);
      await fetchCart();
    } catch (e) {
      // Handle error
    }
  }

  Future<void> decrementQuantity(String itemId) async {
    final item = state.firstWhere((i) => i.id == itemId);
    if (item.quantity > 1) {
      try {
        await _apiService.updateItemQuantity(itemId, item.quantity - 1);
        await fetchCart();
      } catch (e) {
        // Handle error
      }
    }
  }

  Future<void> removeItem(String itemId) async {
    try {
      await _apiService.removeItem(itemId);
      await fetchCart();
    } catch (e) {
      // Handle error
    }
  }

  double get subtotal => state.fold(0, (sum, item) => sum + (item.price * item.quantity));
  int get itemCount => state.fold(0, (sum, item) => sum + item.quantity);
}
