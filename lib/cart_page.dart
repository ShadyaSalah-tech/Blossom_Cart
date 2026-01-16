import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'cart_model.dart';
import 'cart_item_widget.dart';
import 'app_colors.dart';
import 'app_fonts.dart';
import 'cart_cubit.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.simpleCurrency(decimalDigits: 0);

    return BlocBuilder<CartCubit, List<CartItem>>(
      builder: (context, items) {
        final cubit = context.read<CartCubit>();
        final total = cubit.subtotal;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, size: 20, color: AppColor.black),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Cart',
                  style: Appfonts.textStyle4.copyWith(fontSize: 24, fontWeight: FontWeight.w400),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.shopping_cart, color: Color(0xffF27DAF), size: 28),
              ],
            ),
            centerTitle: true,
            actions: const [
               SizedBox(width: 48), // Balancing leading
            ],
          ),
          body: Column(
            children: [
              Expanded(
                child: items.isEmpty 
                  ? Center(child: Text('Your cart is empty', style: Appfonts.textStyle))
                  : ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        return CartItemWidget(
                          item: items[index],
                          onIncrement: () => cubit.incrementQuantity(items[index].id),
                          onDecrement: () => cubit.decrementQuantity(items[index].id),
                          onDelete: () => _confirmDelete(context, index, items[index].title),
                        );
                      },
                    ),
              ),
              _buildBottomSection(context, currencyFormat, total, items.isNotEmpty),
            ],
          ),
        );
      },
    );
  }

  void _confirmDelete(BuildContext context, int index, String title) {
    final cubit = context.read<CartCubit>();
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          backgroundColor: AppColor.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Delete Item', style: Appfonts.textStyle4.copyWith(fontSize: 18)),
          content: Text('Are you sure you want to remove "$title"?', style: Appfonts.textStyle.copyWith(color: Colors.black)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () {
                cubit.removeItem(cubit.state[index].id);
                Navigator.of(ctx).pop();
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBottomSection(BuildContext context, NumberFormat currencyFormat, double total, bool hasItems) {
    if (!hasItems) return const SizedBox.shrink();
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Subtotal : ',
                  style: Appfonts.textStyle.copyWith(fontSize: 18, color: Colors.black), 
                ),
                Text(
                  currencyFormat.format(total),
                  style: Appfonts.textStyle4.copyWith(fontSize: 18),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Your order is eligible for free delivery',
              style: Appfonts.textStyle.copyWith(fontSize: 15, color: Colors.black),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: 180, // Narrow button as in picture
              height: 48,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffE9469A),
                  foregroundColor: AppColor.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4), // Square-ish as in picture
                  ),
                ),
                child: const Text(
                  'Checkout',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
