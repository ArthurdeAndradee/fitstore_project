import 'package:fitstore/features/Home/shop_home_page.dart';
import 'package:fitstore/home_page.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AppRouter {
  late final GoRouter _router;

  AppRouter() {
    _router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          name: 'home',
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: '/home',
          name: 'shopHome',
          builder: (context, state) => const ShopHomePage(),
        ),
      ],
    );
  }

  GoRouter get router => _router;
}
