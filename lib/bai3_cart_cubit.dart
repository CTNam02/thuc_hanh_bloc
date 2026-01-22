import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubits/cart_cubit.dart';
import 'models/product.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CartCubit(),
      child: const CartView(),
    );
  }
}

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final products = [
      Product("iPhone 15", 999),
      Product("MacBook Pro", 2000),
      Product("AirPods", 150),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Level 3 – Cart Cubit"),
      ),
      body: Column(
        children: [
          // Danh sách sản phẩm
          Expanded(
            child: ListView(
              children: products.map((product) {
                return ListTile(
                  title: Text(product.name),
                  subtitle: Text("\$${product.price}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () {
                      context.read<CartCubit>().addToCart(product);
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          // Tổng tiền
          BlocBuilder<CartCubit, List<Product>>(
            builder: (context, cart) {
              final total =
                  context.read<CartCubit>().totalPrice;

              return Container(
                padding: const EdgeInsets.all(20),
                color: Colors.blue.shade50,
                child: Column(
                  children: [
                    Text("Số sản phẩm: ${cart.length}"),
                    Text(
                      "Tổng tiền: \$${total}",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        context.read<CartCubit>().clearCart();
                      },
                      child: const Text("Xóa giỏ hàng"),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
