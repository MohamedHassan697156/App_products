part of 'home_cubit.dart';

@immutable
sealed class HomeState {}
final class HomeInitial extends HomeState {}

final class ProductLoading extends HomeState {}

final class ProductLoaded extends HomeState {
  final List<Products> products;

  ProductLoaded(this.products);
}

final class ProductError extends HomeState {
  final String message;

  ProductError(this.message);
}
