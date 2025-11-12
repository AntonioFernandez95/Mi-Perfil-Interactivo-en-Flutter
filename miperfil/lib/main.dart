import 'package:flutter/material.dart';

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

//PANTALLA DE FORMULARIO

class FormularioPantalla extends StatefulWidget {
  const FormularioPantalla({super.key});

  @override
  State<FormularioPantalla> createState() => _FormularioPantallaState();
}

class _FormularioPantallaState extends State<FormularioPantalla> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _correoController = TextEditingController();

  String? _colorFavoritoSeleccionado;
  bool _recibeNotificaciones = true;
  double _edadSeleccionada = 35.0;
  bool _aceptaTerminos = false;

  final List<String> _colores = ['Rojo', 'Verde', 'Azul', 'Amarillo'];

  @override
  void initState() {
    super.initState();
    _colorFavoritoSeleccionado = _colores.first;
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _correoController.dispose();
    super.dispose();
  }

  String? _validarCorreo(String? value) {
    if (value == null || value.isEmpty) {
      return 'El correo no puede estar vacío.';
    }
    if (!value.contains('@')) {
      // Validación de que contenga '@'
      return 'Debe contener un @ válido.';
    }
    return null;
  }

  void _verPerfil() {
    if (!_formKey.currentState!.validate()) {
      _mostrarMensajeError(
        'Por favor, completa correctamente los campos de texto.',
      );
      return;
    }

    if (!_aceptaTerminos) {
      _mostrarMensajeError(
        'Debes aceptar los términos y condiciones para continuar.',
      );
      return;
    }

    // Crear el objeto de datos
    final perfil = PerfilData(
      nombre: _nombreController.text,
      correo: _correoController.text,
      colorFavorito: _colorFavoritoSeleccionado!,
      recibeNotificaciones: _recibeNotificaciones,
      edad: _edadSeleccionada.round(),
      aceptaTerminos: _aceptaTerminos,
    );

    // Navegar a la pantalla de perfil, pasando el objeto PerfilData
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PerfilPantalla(perfil: perfil)),
    );
  }

  void _mostrarMensajeError(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: Colors.redAccent,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulario de Perfil'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Text(
                'Datos Personales',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Divider(height: 30),

              // 1. Nombre Completo
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre Completo',
                  icon: Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, introduce tu nombre.';
                  }
                  return null;
                },
                onChanged: (value) {
                  // Se puede observar el evento onChanged aquí
                },
              ),
              const SizedBox(height: 20),

              // 2. Correo Electrónico (con validación de '@')
              TextFormField(
                controller: _correoController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Correo Electrónico',
                  icon: Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                ),
                validator: _validarCorreo,
                onChanged: (value) {
                  // Se puede observar el evento onChanged aquí
                },
              ),
              const SizedBox(height: 30),

              // 3. Selector
              Row(
                children: [
                  const Icon(Icons.palette, color: Colors.grey),
                  const SizedBox(width: 15),
                  const Text('Color Favorito:', style: TextStyle(fontSize: 16)),
                  const Spacer(),
                  DropdownButton<String>(
                    value: _colorFavoritoSeleccionado,
                    items: _colores.map<DropdownMenuItem<String>>((
                      String value,
                    ) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        // Uso de setState()
                        _colorFavoritoSeleccionado = newValue;
                      });
                    },
                  ),
                ],
              ),
              const Divider(),
              const SizedBox(height: 10),

              // 4. Interruptor
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.notifications, color: Colors.grey),
                      SizedBox(width: 15),
                      Text(
                        'Recibir Notificaciones:',
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  Switch(
                    value: _recibeNotificaciones,
                    onChanged: (bool value) {
                      setState(() {
                        // Uso de setState()
                        _recibeNotificaciones = value;
                      });
                    },
                  ),
                ],
              ),
              const Divider(),
              const SizedBox(height: 10),

              // 5. Para la edad
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.cake, color: Colors.grey),
                      const SizedBox(width: 15),
                      Text(
                        'Edad: ${_edadSeleccionada.round()}',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  Slider(
                    value: _edadSeleccionada,
                    min: 10,
                    max: 70,
                    divisions: 60,
                    label: _edadSeleccionada.round().toString(),
                    activeColor: Theme.of(context).colorScheme.secondary,
                    onChanged: (double newValue) {
                      setState(() {
                        // Uso de setState()
                        _edadSeleccionada = newValue;
                      });
                    },
                  ),
                ],
              ),
              const Divider(),
              const SizedBox(height: 20),

              // 6. Casilla de verificación para términos
              Row(
                children: [
                  Checkbox(
                    value: _aceptaTerminos,
                    onChanged: (bool? newValue) {
                      setState(() {
                        // Uso de setState()
                        _aceptaTerminos = newValue ?? false;
                      });
                    },
                  ),
                  const Expanded(
                    child: Text(
                      'Acepto los términos y condiciones de uso.',
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              // 7. Botón "Ver perfil"
              ElevatedButton.icon(
                onPressed: _verPerfil,
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Ver perfil', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: _aceptaTerminos
                      ? Colors.blueAccent
                      : Colors.grey,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//PANTALLA DE PERFIL

class PerfilPantalla extends StatelessWidget {
  final PerfilData perfil;

  const PerfilPantalla({super.key, required this.perfil});

  Widget _buildDetailRow(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Perfil'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: <Widget>[
            Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(25.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Center(
                      child: Column(
                        children: [
                          const CircleAvatar(
                            radius: 50,
                            backgroundColor: Colors.blueAccent,
                            child: Icon(
                              Icons.account_circle,
                              size: 70,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Text(
                            perfil.nombre,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            perfil.correo,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                          const Divider(height: 30, thickness: 2),
                        ],
                      ),
                    ),

                    _buildDetailRow(
                      Icons.cake,
                      'Edad',
                      '${perfil.edad} años',
                      Colors.orange,
                    ),
                    _buildDetailRow(
                      Icons.color_lens,
                      'Color Favorito',
                      perfil.colorFavorito,
                      Colors.purple,
                    ),
                    _buildDetailRow(
                      perfil.recibeNotificaciones
                          ? Icons.toggle_on
                          : Icons.toggle_off,
                      'Notificaciones',
                      perfil.recibeNotificaciones
                          ? 'Activadas'
                          : 'Desactivadas',
                      perfil.recibeNotificaciones ? Colors.green : Colors.red,
                    ),
                    _buildDetailRow(
                      Icons.verified_user,
                      'Términos Aceptados',
                      perfil.aceptaTerminos ? 'Sí' : 'No',
                      Colors.blue,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),

            // Botón Volver
            ElevatedButton.icon(
              onPressed: () {
                // Usa Navigator.pop para volver y pasar el resultado
                Navigator.pop(context, "Perfil consultado correctamente");
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('Volver', style: TextStyle(fontSize: 18)),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(200, 50),
                backgroundColor: Colors.grey[300],
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
