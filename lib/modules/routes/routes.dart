import 'package:go_router/go_router.dart';
import 'package:solarcast_frontend/modules/Auth/auth.dart';
import 'package:solarcast_frontend/modules/Details/details_screen.dart';
import 'package:solarcast_frontend/modules/Main/navigation.dart';
import 'package:solarcast_frontend/modules/Splash/splash_screen.dart';

// Define GoRouter
final GoRouter router = GoRouter(
  initialLocation: '/', // Set initial route
  routes: [
    GoRoute(path: '/main', builder: (context, state) => BottomNavBar()),
    GoRoute(path: '/', builder: (context, state) => SplashScreen()),
    GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
    GoRoute(path: '/details', builder: (context, state) => DetailsScreen()),
  ],
);
