import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/product.dart';

class CartCubit extends Cubit<List<Product>> {
  CartCubit() : super([]);

  void addToCart(Product product) {
    emit([...state, product]);
  }

  void clearCart() {
    emit([]);
  }

  double get totalPrice =>
      state.fold(0, (sum, item) => sum + item.price);
}
