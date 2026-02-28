import 'package:flutter/material.dart';
import '../../features/admin/presentation/screens/admin_dashboard_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/batch/presentation/screens/booking_screen.dart';
import '../../features/dashboard/presentation/screens/home_screen.dart';
import '../../features/data/models/hotel_model.dart';
import '../../features/item/presentation/screens/hotel_detail_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String hotelDetail = '/hotel-detail';
  static const String booking = '/booking';
  static const String admin = '/admin';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _buildRoute(const SplashScreen());

      case onboarding:
        return _buildRoute(const OnboardingScreen());

      case login:
        return _buildRoute(const LoginScreen());

      case register:
        return _buildRoute(const RegisterScreen());

      case home:
        return _buildRoute(const HomeScreen());

      case hotelDetail:
        final hotel = settings.arguments as HotelModel;
        return _buildRoute(HotelDetailScreen(hotel: hotel));

      case booking:
        final args = settings.arguments as Map<String, dynamic>;
        return _buildRoute(
          BookingScreen(
            hotel: args['hotel'] as HotelModel,
            room: args['room'] as RoomModel,
          ),
        );

      case admin:
        return _buildRoute(const AdminDashboardScreen());

      default:
        return _buildRoute(
          Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }

  static MaterialPageRoute _buildRoute(Widget page) {
    return MaterialPageRoute(builder: (_) => page);
  }
}
