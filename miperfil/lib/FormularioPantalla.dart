import 'package:flutter/material.dart';
import 'PerfilPantalla.dart';
import 'main.dart';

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
