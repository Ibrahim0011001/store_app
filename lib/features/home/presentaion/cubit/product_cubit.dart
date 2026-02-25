




import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/features/home/data/models/product_model.dart';
import 'package:store_app/features/home/presentaion/cubit/product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this.dio) : super(ProductInitial());
  final Dio dio;
  List<ProductModel> products=[];
  getproducts()async{
    emit(ProductLoading());
    try {
      final res=await dio.get('https://dummyjson.com/products');
      if (res.statusCode==200) {
          for (var product in res.data['products']) {
        products.add(ProductModel.fromjson(product));
      }
      emit(ProductSuccess(products: products));
      }else{
        emit(ProductError('error satus code'));
      }
    
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}