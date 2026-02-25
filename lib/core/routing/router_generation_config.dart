
import 'package:go_router/go_router.dart';
import 'package:store_app/core/routing/app_routing.dart';
import 'package:store_app/features/auth/presentaion/view/login_screen.dart';
import 'package:store_app/features/home/presentaion/view/home_screen.dart';


class RouterGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.homescreen,
    routes: [
      GoRoute(
        name: AppRoutes.homescreen,
        path: AppRoutes.homescreen,
        builder: (context, state) =>  HomeScreen(),
      ),
     
 GoRoute(
        name: AppRoutes.loginscreen,
        path: AppRoutes.loginscreen,
        builder: (context, state) => LoginScreen()
      ),
     
    
    ],
  );
}
