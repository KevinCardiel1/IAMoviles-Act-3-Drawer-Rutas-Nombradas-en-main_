
import 'package:flutter/material.dart';
import '../main.dart';

class PaginaCuidado extends StatelessWidget {
  const PaginaCuidado({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: const Text("Cuidado de las Flores"),
        backgroundColor: Colors.pinkAccent,
      ),
      drawer: const MiDrawer(),
      body: Center(
        child: Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.pink.withOpacity(0.5),
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              'https://raw.githubusercontent.com/KevinCardiel1/imagenes-para-flutter-6I-11-FEB-2026/refs/heads/main/cuidado.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
