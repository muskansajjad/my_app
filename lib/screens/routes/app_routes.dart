import 'package:get/get.dart';
import '../authentication/splash_screen.dart';
import '../authentication/login_screen.dart';
import '../authentication/register_screen.dart';
import '../admins/admin_dashboard.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String dashboard = '/dashboard';

  static final List<GetPage> routes = [
    GetPage(
      name: splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: login,
      page: () =>const  LoginScreen(),
    ),
    GetPage(
      name:register,
     page:() => const RegisterScreen(),
    ),
    GetPage(
      name: dashboard,
      page: () =>const AdminDashboard(),
    ),
  ];
}