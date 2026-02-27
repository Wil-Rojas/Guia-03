import 'package:flutter/material.dart';

class Pagina02 extends StatelessWidget {
  const Pagina02({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Página 02 - Personalizada'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        // Ocultar el botón de retroceso automático
        automaticallyImplyLeading: false,
        // Agregar botón personalizado en el AppBar
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Regresar con confirmación
            _mostrarDialogoConfirmacion(context);
          },
        ),
        // Acciones adicionales en el AppBar
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              // Navegar directamente a home (pop hasta la primera página)
              Navigator.popUntil(context, (route) => route.isFirst);
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Recargar la página (simulado)
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Página recargada'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Página 2',
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            
            // Tarjeta de información
            Card(
              margin: const EdgeInsets.all(20),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      size: 60,
                      color: Colors.purple,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Información de Navegación',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Has llegado a esta página usando Navigator.push(). '
                      'Puedes regresar usando el botón personalizado o el botón de acción.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    
                    // Contadores de navegación
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildInfoChip(
                          'Pila actual',
                          '${ModalRoute.of(context)?.isCurrent}',
                          Icons.route,
                        ),
                        _buildInfoChip(
                          '¿Primera?',
                          '${ModalRoute.of(context)?.isFirst}',
                          Icons.first_page,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Botones de navegación
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                // Botón regresar normal
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Regresar'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                  ),
                ),
                
                // Botón regresar con datos
                ElevatedButton.icon(
                  onPressed: () {
                    // Regresar enviando datos
                    Navigator.pop(context, 'Datos desde Página 2');
                  },
                  icon: const Icon(Icons.send),
                  label: const Text('Regresar con datos'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                  ),
                ),
                
                // Botón ir a home
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  icon: const Icon(Icons.home),
                  label: const Text('Ir a inicio'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget para chips de información
  Widget _buildInfoChip(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.purple.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.purple),
          const SizedBox(width: 4),
          Text('$label: $value'),
        ],
      ),
    );
  }

  // Mostrar diálogo de confirmación
  void _mostrarDialogoConfirmacion(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmar'),
          content: const Text('¿Estás seguro de que deseas regresar?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context), // Cerrar diálogo
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Cerrar diálogo
                Navigator.pop(context); // Regresar página
              },
              child: const Text('Aceptar'),
            ),
          ],
        );
      },
    );
  }
}