import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final items = cart.items.values.toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Your Cart'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final cartItem = items[index];
                final product = cartItem.product;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListTile(
                          leading: Image.asset(product.image, width: 80),
                          title: Text(product.name),
                          subtitle: Text(
                            '₱${product.price.toStringAsFixed(2)} x ${cartItem.quantity}',
                          ),
                          // trailing: IconButton(
                          //   icon: const Icon(Icons.remove_circle),
                          //   onPressed: () {
                          //     cart.remoFromCart(item.id);
                          //   },
                          // ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () {
                                  cart.decrementQuantity(product.id);
                                },
                                icon: Icon(Icons.remove_circle_outline),
                              ),
                              Text('${cartItem.quantity}'),
                              IconButton(
                                onPressed: () {
                                  cart.incrementQuantity(product.id);
                                },
                                icon: Icon(Icons.add_circle_outline),
                              ),
                            ],
                          ),
                        ),
                      ),

                      //const SizedBox(height: 10),
                    ],
                  ),
                );
              },
            ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.deepPurple,
        // child: Text(
        //   'Total: ₱${cart.totalPrice.toStringAsFixed(2)}',
        //   style: const TextStyle(color: Colors.white, fontSize: 18),
        // ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Total: ₱${cart.totalPrice.toStringAsFixed(2)}',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            ElevatedButton(
              //onPressed: () {},
              onPressed: cart.items.isEmpty
                  ? null
                  : () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Checkout Successfull'),
                          content: Text('Thank you for your purchase!'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                cart.clearCart();
                                Navigator.pop(context);
                              },
                              child: Text('OK'),
                            ),
                          ],
                        ),
                      );
                    },
              child: Text('Checkout'),
            ),
          ],
        ),
      ),
    );
  }
}
