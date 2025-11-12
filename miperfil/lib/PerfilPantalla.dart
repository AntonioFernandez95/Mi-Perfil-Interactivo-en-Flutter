import 'package:flutter/material.dart';
import 'main.dart';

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
