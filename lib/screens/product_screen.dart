import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_cart/cubit/cart_cubit.dart';
import 'package:shopping_cart/cubit/cart_state.dart';
import 'package:shopping_cart/models/product_model.dart';
import 'package:shopping_cart/screens/cart_screen.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shop"),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Stack(
              children: [
                IconButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CartScreen()),
                  ),
                  icon: Icon(Icons.shopping_cart),
                ),
                Positioned(
                  right: 4,
                  top: 4,
                  child: BlocBuilder<CartCubit, CartState>(
                    buildWhen: (previous, current) =>
                        previous.itemCount != current.itemCount,
                    builder: (context, state) {
                      if (state.itemCount == 0) return SizedBox();

                      return CircleAvatar(
                        radius: 9,
                        backgroundColor: Colors.red,
                        child: Text(
                          "${state.itemCount}",
                          style: TextStyle(fontSize: 11, color: Colors.white),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: demoProducts.length,
        itemBuilder: (context, index) {
          final product = demoProducts[index];
          return ListTile(
            title: Text(product.name),
            subtitle: Text("\$${product.price}"),
            trailing: ElevatedButton(
              onPressed: () => context.read<CartCubit>().addProduct(product),
              child: Text("Add"),
            ),
          );
        },
      ),
    );
  }
}
