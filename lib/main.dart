import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Material App',
      home: Inicio(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App login'),
      ),
      body: const Cuerpo(),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=1400&q=80',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Titulo(),
            SizedBox(height: 20),
            CampoUser(),
            CampoPass(),
            SizedBox(height: 20),
            BotonEntrar(),
          ],
        ),
      ),
    );
  }
}

class Titulo extends StatelessWidget {
  const Titulo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Login",
      style: TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }
}

class CampoUser extends StatelessWidget {
  const CampoUser({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 35.0, vertical: 10.0),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Ingresa tu usuario",
          filled: true,
          fillColor: Colors.white70,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}

class CampoPass extends StatelessWidget {
  const CampoPass({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 35.0, vertical: 10.0),
      child: TextField(
        obscureText: true,
        decoration: InputDecoration(
          hintText: "Ingresa tu contraseña",
          filled: true,
          fillColor: Colors.white70,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}

class BotonEntrar extends StatelessWidget {
  const BotonEntrar({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {}, // ← ahora sí se puede presionar
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromRGBO(59, 111, 100, 1),
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
      ),
      child: const Text(
        "Entrar",
        style: TextStyle(
          color: Color.fromARGB(255, 74, 231, 184),
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
