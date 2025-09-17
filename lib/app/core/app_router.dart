import 'package:go_router/go_router.dart';
import 'package:myapp/app/presentation/views/attraction_detail/attraction_detail_screen.dart';
import 'package:myapp/app/presentation/views/category/category_screen.dart';
import 'package:myapp/app/presentation/views/discover/discover_screen.dart';
import 'package:myapp/app/presentation/views/favorites/favorites_screen.dart';
import 'package:myapp/app/presentation/views/home/home_screen.dart';
import 'package:myapp/app/presentation/views/profile/profile_screen.dart';
import 'package:myapp/app/presentation/views/qr_scanner/qr_scanner_screen.dart';
import 'package:myapp/app/presentation/views/add_attraction/add_attraction_screen.dart';
import 'package:myapp/app/presentation/views/splash/splash_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/category/:name',
        builder: (context, state) =>
            CategoryScreen(categoryName: state.pathParameters['name']!),
      ),
      GoRoute(
        path: '/discover',
        builder: (context, state) => const DiscoverScreen(),
      ),
      GoRoute(
        path: '/favorites',
        builder: (context, state) => const FavoritesScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/qr_scanner',
        builder: (context, state) => const QrScannerScreen(),
      ),
      GoRoute(
        path: '/add_attraction',
        builder: (context, state) => const AddAttractionScreen(),
      ),
      GoRoute(
        path: '/attraction/:name',
        builder: (context, state) => AttractionDetailScreen(
          attractionName: state.pathParameters['name']!,
        ),
      ),
    ],
  );
}
