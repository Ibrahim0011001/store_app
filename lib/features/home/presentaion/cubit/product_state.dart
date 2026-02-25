import 'package:store_app/features/home/data/models/product_model.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductSuccess extends ProductState {
  List<ProductModel> products=[];
  ProductSuccess({required this.products});
}

class ProductError extends ProductState {
  final String message;
  ProductError(this.message);
}