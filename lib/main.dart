import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/paginas/home_page.dart';
import 'package:myapp/paginas/login_page.dart';
import 'package:myapp/paginas/proyectos_page.dart';
import 'package:myapp/paginas/registro_page.dart';
import 'package:myapp/paginas/empleados_page.dart';
import 'package:myapp/paginas/proyecto_detalle_page.dart';

void main() {
  runApp(const MyApp());
}

final GoRouter _router = GoRouter(
  initialLocation: '/', // Set the initial location to the home page
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const HomePage();
      },
    ),
    GoRoute(
      path: '/login',
      builder: (BuildContext context, GoRouterState state) {
        return const LoginPage();
      },
    ),
    GoRoute(
      path: '/registro',
      builder: (BuildContext context, GoRouterState state) {
        return const RegistroPage();
      },
    ),
    GoRoute(
      path: '/proyectos',
      builder: (BuildContext context, GoRouterState state) {
        return const ProyectosPage();
      },
    ),
    GoRoute(
        path: '/proyecto_detalle',
        builder: (BuildContext context, GoRouterState state) {
          final String imagePath = state.extra as String? ?? '';
          return ProyectoDetallePage(imagePath: imagePath);
        }),
    GoRoute(
      path: '/empleados',
      builder: (BuildContext context, GoRouterState state) {
        return const EmpleadosPage();
      },
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      title: 'Dario\'s Buildings',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
        ),
      ),
    );
  }
}
