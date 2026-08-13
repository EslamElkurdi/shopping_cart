import 'package:shopping_cart/models/cart_item_model.dart';

class CartState {
  final List<CartItem>  items;
  CartState(this.items);

  double get totalPrice => items.fold(0, (sum, item) => sum + item.totalPrice,);
  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);
  
  }