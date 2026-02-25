import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this.dio) : super(AuthInitial());
  final Dio dio;
  Future<void> login({
    required String username,
    required String password,
  }) async {
    emit(AuthLoading());

    final response = await dio.post(
      'https://dummyjson.com/auth/login',
      data: {'username': username, 'password': password},
      options: Options(headers: {"Content-Type": "application/json"}),
    );

    if (response.statusCode == 200) {
      emit(AuthSuccess(response.data));
    } else {
      emit(AuthError(response.data["message"] ?? "Login Failed"));
    }
  }
}
