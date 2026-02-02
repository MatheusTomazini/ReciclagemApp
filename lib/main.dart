import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/auth_viewmodel.dart';
import 'views/login_view.dart';
import 'views/home_view.dart';
import 'views/splash_view.dart';
import 'views/qr_scan_view.dart';
import 'views/map_view.dart';
import 'views/map_view.dart';
import 'views/map_login_view.dart';

void main() {
  runApp(const EcoCotiaApp());
}

class EcoCotiaApp extends StatelessWidget {
  const EcoCotiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()..listenToAuthState()),
      ],
      child: MaterialApp(
        title: 'EcoCotia',
        theme: ThemeData(
          primarySwatch: Colors.green,
        ),
        initialRoute: '/map',
        routes: {
          '/': (context) => const SplashView(),
          '/login': (context) => const LoginView(),
          '/home': (context) => const HomeView(),
          '/qr': (context) => QrScanView(),
          '/map': (context) => const MapLoginView(),
        },
      ),
    );
  }
}