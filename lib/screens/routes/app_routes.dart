import 'package:get/get.dart';
import '../authentication/splash.dart';
import '../authentication/login.dart';
import '../authentication/register.dart';
import '../../vendor/admin_dashboard.dart';

class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const adminDashboard = '/admin-dashboard';

  static final routes = [
    GetPage(name: splash, page: () => const SplashScreen()),
    GetPage(name: login, page: () => const LoginScreen()),
    GetPage(name: register, page: () => const RegisterScreen()),
    GetPage(name: adminDashboard, page: () => const AdminDashboard()),
  ];
}