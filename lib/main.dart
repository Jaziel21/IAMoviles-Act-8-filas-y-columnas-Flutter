import 'package:flutter/material.dart';

void main() => runApp(const LibreriaApp());

class LibreriaApp extends StatelessWidget {
  const LibreriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaLibreria(),
    );
  }
}
// --- LIBRERÍA DE ESTILOS AJMG ---
class AJMG {
  static const Color azulFondo = Colors.blue;
  static const Color blanco = Colors.white;

  // Gradientes Exóticos (Sustituyen a los colores planos anteriores)
  static const List<Color> gradNaranja = [Color(0xFFFF9966), Color(0xFFFF5E62)];
  static const List<Color> gradAmarillo = [Color(0xFFFDC830), Color(0xFFF37335)];
  static const List<Color> gradMagenta = [Color(0xFF8E2DE2), Color(0xFF4A00E0)];
  static const List<Color> gradVerde = [Color(0xFF00F260), Color(0xFF0575E6)];
  static const List<Color> gradAzul = [Color(0xFF11998e), Color(0xFF38ef7d)];
  static const List<Color> gradRojo = [Color(0xFFf12711), Color(0xFFf5af19)];

  // Configuración de diseño (Manteniendo tus medidas originales)
  static const double redondeo = 20.0;
  static const double margen = 10.0;
  
  static const TextStyle textoContainer = TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontSize: 18, // Tamaño solicitado
  );
}



class PantallaLibreria extends StatelessWidget {
  const PantallaLibreria({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AJMG.azulFondo,
        title: const Text("Librería AJMG", style: TextStyle(color: AJMG.blanco)),
        actions: const [
          Icon(Icons.style, color: AJMG.blanco),
          SizedBox(width: 15),
          Icon(Icons.palette, color: AJMG.blanco),
          SizedBox(width: 15),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              _filaDoble(
                "Grad. Naranja", Icons.gradient, AJMG.gradNaranja, 
                "Grad. Amarillo", Icons.gradient, AJMG.gradAmarillo
              ),
              _filaDoble(
                "Grad. Magenta", Icons.gradient, AJMG.gradMagenta, 
                "Grad. Verde", Icons.gradient, AJMG.gradVerde
              ),
              _filaDoble(
                "Grad. Azul", Icons.gradient, AJMG.gradAzul, 
                "Grad. Rojo", Icons.gradient, AJMG.gradRojo
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _filaDoble(String txt1, IconData ico1, List<Color> col1, String txt2, IconData ico2, List<Color> col2) {
    return Expanded(
      child: Row(
        children: [
          _itemLibreria(txt1, ico1, col1),
          _itemLibreria(txt2, ico2, col2),
        ],
      ),
    );
  }

  Widget _itemLibreria(String texto, IconData icono, List<Color> colores) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(AJMG.margen),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: colores,
          ),
          borderRadius: BorderRadius.circular(AJMG.redondeo),
          boxShadow: [
            BoxShadow(
              color: colores[0].withOpacity(0.3),
              blurRadius: 6,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, color: Colors.white, size: 30), // Icono grande y centrado
            const SizedBox(height: 8),
            Text(texto, style: AJMG.textoContainer, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
