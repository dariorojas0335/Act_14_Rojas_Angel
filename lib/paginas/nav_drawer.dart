import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavDrawer extends StatelessWidget {
  const NavDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.green,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Dario\'s Buildings', // Título de la cabecera
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
                Icon(
                  Icons.construction,
                  color: Colors.white,
                )
              ],
            ),
          ),
          // Opciones del menú basadas en el boceto
          _crearElementoMenu(Icons.home, 'Inicio', context, () => context.go('/')),
          _crearElementoMenu(Icons.assignment, 'Proyectos', context, () => context.go('/proyectos')),
          _crearElementoMenu(Icons.group, 'Empleados', context, () => context.go('/empleados')),
          _crearElementoMenu(Icons.business_center, 'Clientes', context, () {}),
          _crearElementoMenu(Icons.construction, 'Materiales', context, () {}),
          _crearElementoMenu(Icons.local_shipping, 'Maquinaria', context, () {}),
          _crearElementoMenu(Icons.receipt_long, 'Facturas', context, () {}),
          const Divider(), // Línea divisoria
          _crearElementoMenu(Icons.login, 'Login', context, () => context.go('/login')),
          _crearElementoMenu(Icons.person_add, 'Register', context, () => context.go('/registro')),
          _crearElementoMenu(Icons.exit_to_app, 'Cerrar sesión', context, () => context.go('/login')), // Redirige a login al cerrar sesión
        ],
      ),
    );
  }

  // Función auxiliar para crear elementos del menú
  Widget _crearElementoMenu(IconData icon, String text, BuildContext context, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(text),
      onTap: () {
        Navigator.pop(context); // Cierra el drawer al tocar
        onTap();
      },
    );
  }
}
