import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shopping_cart/cubit/cart_state.dart';
import 'package:shopping_cart/models/cart_item_model.dart';
import 'package:shopping_cart/models/product_model.dart';

class CartCubit  extends Cubit<CartState>{
  CartCubit() : super(CartState([]));

  void addProduct(Product product){
    final existingIndex = state.items.indexWhere( (item) => item.product.id == product.id,);

    if(existingIndex != -1) {
      final updateItems = List<CartItem>.from(state.items);
      updateItems[existingIndex] = updateItems[existingIndex].copyWith(
        quantity: updateItems[existingIndex].quantity + 1,
      );
      emit(CartState(updateItems));
    } else {
      emit(CartState([...state.items,CartItem(product: product, quantity: 1)]));
    }
  }

  void removeProduct(int productId){
    final updatedItems = state.items.where((item) => item.product.id != productId,).toList();
    emit(CartState(updatedItems));
  }

  void updateQuantity(int productId ,int newQuantity){
    if(newQuantity <= 0){
      removeProduct(productId);
      return;
    }
    final updatedItems = state.items.map((item){
      if(item.product.id == productId){
        return item.copyWith(quantity: newQuantity);
      }
      return item;
    } ,).toList();
    emit(CartState(updatedItems));
  }

  void clearCart() => emit(CartState([]));
  
}