import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

import '../../../model/product_model.dart';
import '../../../model/products_model.dart';
import '../../../network/ap_service.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  static HomeCubit get(context) => BlocProvider.of(context);
  void fetchProducts() async {
    emit(ProductLoading());
    try {
      final products = await ApiService.getProducts();
      emit(ProductLoaded(products));
    } catch (e) {
      emit(ProductError("Failed to fetch products"));
    }
  }

}
class CartCubit extends Cubit<List<Products>> {
  CartCubit() : super([]);

  void addToCart(Products product) {
    final updatedCart = List<Products>.from(state)..add(product);
    emit(updatedCart);
  }

  void removeFromCart(Products product) {
    final updatedCart = List<Products>.from(state)..remove(product);
    emit(updatedCart);
  }

  void clearCart() {
    emit([]);
  }
}