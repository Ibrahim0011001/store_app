import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/core/routing/router_generation_config.dart';
import 'package:store_app/features/auth/presentaion/cubit/auth_cubit.dart';
import 'package:store_app/features/home/presentaion/cubit/product_cubit.dart';

void main() {
 //   DioHelper.initDio();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit(Dio()), ),
               BlocProvider(create: (context) => ProductCubit(Dio()), ),

      ],
      
      child: MaterialApp.router(
          routerConfig: RouterGenerationConfig.goRouter,
        title: 'Store',
        theme: ThemeData(
          
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
      ),
    );
  }
}

