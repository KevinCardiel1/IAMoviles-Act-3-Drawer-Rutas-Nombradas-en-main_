import 'package:flutter/material.dart';
import 'LasPaginas/inicio.dart';
import 'LasPaginas/flores.dart';
import 'LasPaginas/macetas.dart';
import 'LasPaginas/cuidado.dart';

void main() => runApp(const FloreriaAjolote());

class FloreriaAjolote extends StatelessWidget {
  const FloreriaAjolote({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Florería Ajolote',
      initialRoute: '/',
      routes: {
        '/': (context) => const PaginaInicio(),
        '/flores': (context) => const PaginaFlores(),
        '/macetas': (context) => const PaginaMacetas(),
        '/cuidado': (context) => const PaginaCuidado(),
      },
    );
  }
}

class MiDrawer extends StatelessWidget {
  const MiDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.pinkAccent),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundImage: NetworkImage('https://raw.githubusercontent.com/KevinCardiel1/imagenes-para-flutter-6I-11-FEB-2026/refs/heads/main/ajolotelogo.png'),
                  radius: 40,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          "FLORERIA AJOLOTE",
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text("contacto@ajolote.com", style: TextStyle(color: Colors.white, fontSize: 12)),
                      const Text("Tel: 555-123-456", style: TextStyle(color: Colors.white, fontSize: 12)),
                      const Text("Av. Flores 123", style: TextStyle(color: Colors.white, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Colors.pink),
            title: const Text("Inicio"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/');
            },
          ),
          ListTile(
            leading: const Icon(Icons.local_florist, color: Colors.pink),
            title: const Text("Flores"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/flores');
            },
          ),
          ListTile(
            leading: const Icon(Icons.filter_vintage, color: Colors.pink),
            title: const Text("Macetas"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/macetas');
            },
          ),
          ListTile(
            leading: const Icon(Icons.health_and_safety, color: Colors.pink),
            title: const Text("Cuidado"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/cuidado');
            },
          ),
        ],
      ),
    );
  }
}
