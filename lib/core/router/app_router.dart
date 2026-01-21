import 'package:go_router/go_router.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/movies/presentation/screens/home_screen.dart';
import '../../features/movies/presentation/screens/details_screen.dart';
import '../../features/booking/presentation/screens/booking_screen.dart';
import '../../features/booking/data/models/booking_info.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/details/:id',
        builder: (context, state) =>
            DetailsScreen(movieId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/booking',
        builder: (context, state) {
          final bookingInfo = state.extra as BookingInfo;
          return BookingScreen(bookingInfo: bookingInfo);
        },
      ),
    ],
  );
}
