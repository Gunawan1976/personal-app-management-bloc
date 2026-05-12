import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vcc_remake_bloc/features/add_page/presentation/add_pages.dart';
import 'package:vcc_remake_bloc/features/home_page/presentation/pages/calender_page.dart';
import 'package:vcc_remake_bloc/features/index_page.dart';
import 'package:vcc_remake_bloc/features/schedule/presentation/pages/schedule_pages.dart';
import 'package:vcc_remake_bloc/features/setting/presentation/setting_pages.dart';
import 'package:vcc_remake_bloc/features/splash_screen.dart';
import 'package:vcc_remake_bloc/features/home_page/presentation/pages/home_pages.dart';
import 'package:vcc_remake_bloc/features/task/presentation/task_pages.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      // GoRoute(
      //   path: '/login',
      //   name: 'login',
      //   builder: (context, state) => const LoginPage(),
      // ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return IndexPage(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                builder: (context, state) => const CalendarPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/schedule',
                name: 'schedule',
                builder: (context, state) => SchedulePages(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/task',
                name: 'task',
                builder: (context, state) => TaskPages(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/setting',
                name: 'setting',
                builder: (context, state) => SettingsPage(),
              ),
            ],
          ),
        ],
      ),
      // GoRoute(
      //   path: '/detail-produk/:id',
      //   name: 'detail-produk',
      //   parentNavigatorKey: _rootNavigatorKey,
      //   builder: (context, state) {
      //     final id = int.parse(state.pathParameters['id']!);
      //     return SingleProdukPage(id: id);
      //   },
      // ),
      GoRoute(
        path: '/add-page',
        name: 'add-page',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          return const AddPages();
        },
      ),
    ],
  );
}
