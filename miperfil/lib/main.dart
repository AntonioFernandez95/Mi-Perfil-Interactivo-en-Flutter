import 'package:flutter/material.dart';
import 'FormularioPantalla.dart';

//CLASE DE MODELO
class PerfilData {
  final String nombre;
  final String correo;
  final String colorFavorito;
  final bool recibeNotificaciones;
  final int edad;
  final bool aceptaTerminos;

  PerfilData({
    required this.nombre,
    required this.correo,
    required this.colorFavorito,
    required this.recibeNotificaciones,
    required this.edad,
    required this.aceptaTerminos,
  });
}

//FUNCIÓN PRINCIPAL

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Perfil',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.blue,
        ).copyWith(secondary: Colors.amber),
        useMaterial3: true,
      ),
      // La PantallaPrincipal es la ruta inicial
      home: const PantallaPrincipal(),
    );
  }
}

//PANTALLA PRINCIPAL

class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  void _navegarAFormulario(BuildContext context) async {
    // Navigator.push espera un resultado al hacer pop en la siguiente pantalla
    final result = await Navigator.push(
      context,
      //FormularioPantalla está definida más abajo en este mismo archivo.
      MaterialPageRoute(builder: (context) => const FormularioPantalla()),
    );

    // Muestra un SnackBar si se recibe el mensaje "Perfil consultado correctamente"
    if (result != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result),
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Perfil App'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text(
                'Bienvenido a Mi Perfil',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () => _navegarAFormulario(context),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(250, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: Theme.of(context).colorScheme.secondary,
                  foregroundColor: Colors.black,
                ),
                child: const Text(
                  'Ir al formulario',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
