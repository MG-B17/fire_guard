import 'package:fire_gaurd/core/constant/app_route_constant.dart';
import 'package:fire_gaurd/feature/auth/login/presentation/screen/login_screen.dart';
import 'package:fire_gaurd/feature/auth/sing_up/presentation/screen/sing_up_screen.dart';
import 'package:fire_gaurd/feature/fire_detected/presentation/screen/fire_detected_screen.dart';
import 'package:fire_gaurd/feature/home/presentation/screen/home_screen.dart';
import 'package:fire_gaurd/feature/live_camera/presentation/screen/live_camera_screen.dart';
import 'package:fire_gaurd/feature/notifications/presentation/screen/notifications_screens.dart';
import 'package:fire_gaurd/feature/splash/splash_screen.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRoute = GoRouter(
  initialLocation: "/",
  routes: [
    GoRoute(
      path: "/",
      name: AppRouteConstants.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: "/login",
      name: AppRouteConstants.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: "/Singup",
      name: AppRouteConstants.singup,
      builder: (context, state) => const SingUpScreen(),
    ),
    GoRoute(
      path: "/home",
      name: AppRouteConstants.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: "/livecamere",
      name: AppRouteConstants.cameras,
      builder: (context, state) => const LiveCameraScreen(),
    ),
    GoRoute(
      path: "/notification",
      name: AppRouteConstants.notification,
      builder: (context, state) => const NotificationsScreens(),
    ),
    GoRoute(
      path: "/alert",
      name: AppRouteConstants.alert,
      builder: (context, state) => const FireDetectedScreen(),
    ),
  ],
);
