
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:myapp/screens/selection_screen.dart';
import 'package:myapp/screens/passenger_home_screen.dart';
import 'package:myapp/screens/driver_dashboard_screen.dart';
import 'package:myapp/screens/driver_history_screen.dart';
import 'package:myapp/theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

final GoRouter _router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const SelectionScreen();
      },
    ),
    GoRoute(
      path: '/passenger',
      builder: (BuildContext context, GoRouterState state) {
        return const PassengerHomeScreen();
      },
    ),
    GoRoute(
      path: '/driver',
      builder: (BuildContext context, GoRouterState state) {
        return const DriverDashboardScreen();
      },
    ),
    GoRoute(
      path: '/driver/history',
      builder: (BuildContext context, GoRouterState state) {
        return const DriverHistoryScreen();
      },
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp.router(
          title: 'CEOLIN Mobilidade Urbana',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeProvider.themeMode,
          routerConfig: _router,
        );
      },
    );
  }
}
