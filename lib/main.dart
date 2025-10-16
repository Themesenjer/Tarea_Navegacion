import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math'; 

void main() {
  runApp(const MyApp());
}

// Configuración de las rutas de las imágenes de animales domésticos
// ¡LISTA ACTUALIZADA CON TUS NOMBRES DE ARCHIVOS!
// NOTA: Asegúrate de que tu pubspec.yaml tiene 'assets/images/' configurado
final List<Map<String, String>> animalData = [
  // Rutas esperadas: assets/images/nombre_de_archivo.jpg
  {'name': 'Conejo', 'image': 'assets/images/conejo.jpg'},
  {'name': 'Gallina', 'image': 'assets/images/gallina.jpg'},
  {'name': 'Gato', 'image': 'assets/images/gato-cachorro.jpg'},
  {'name': 'Hámster', 'image': 'assets/images/hamster.jpg'},
  {'name': 'Pato', 'image': 'assets/images/pato.jpg'},
  {'name': 'Perro', 'image': 'assets/images/perrito.jpg'},
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navegación Tarea Pablo Reyes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Tema general para la aplicación
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

// -----------------------------------------------------------------------------
// PANTALLA PRINCIPAL: Maneja la navegación y el PageView
// -----------------------------------------------------------------------------

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;
  // PageController para manejar el cambio suave entre pantallas
  final PageController _pageController = PageController();

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // Animación de cambio de página: duración de 400ms con curva suave
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic, 
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Lista de las pantallas
    final List<Widget> screens = <Widget>[
      const HomeScreen(),
      const ImagesScreen(),
      const ShapesScreen(),
      const EmojisScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tarea - Navegación',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold, 
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF673AB7), // Morado profundo
        elevation: 0,
        centerTitle: true,
      ),
      // PageView permite el cambio suave entre las pantallas (animación de cambio)
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          // Actualiza el índice cuando el usuario hace swipe (aunque lo deshabilitamos abajo)
          setState(() {
            _selectedIndex = index;
          });
        },
        // Impedir el desplazamiento manual para forzar el uso del BottomNavigationBar
        physics: const NeverScrollableScrollPhysics(), 
        children: screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, -3), 
            ),
          ],
        ),
        child: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Inicio',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.pets_rounded),
              label: 'Dibujos',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.category_rounded),
              label: 'Formas',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.tag_faces_rounded),
              label: 'Emojis',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: const Color(0xFF673AB7), // Color Morado
          unselectedItemColor: Colors.grey[600],
          // Propiedad importante para una transición agradable
          type: BottomNavigationBarType.fixed, 
          backgroundColor: Colors.transparent, 
          elevation: 0, 
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 1. PANTALLA INICIO (HOME)
// -----------------------------------------------------------------------------

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFEDE7F6), Colors.white], // Degradado de morado claro a blanco
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Título/Header con estilo Poppins
              Text(
                'Hola Ingeniero Luis Chipuxi',
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF4527A0), // Morado oscuro
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              // Mensaje 1
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    'Esta es la tarea de Pablo Reyes',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Mensaje 2
              Text(
                'Usted puede navegar entre las distintas redirecciones existentes, ¡así que adelante, vamos a ello!',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: Colors.black54,
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              const Icon(Icons.arrow_downward_rounded, size: 40, color: Color(0xFF9575CD)),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 2. PANTALLA DIBUJOS (IMÁGENES DE ANIMALES)
// -----------------------------------------------------------------------------

class ImagesScreen extends StatelessWidget {
  const ImagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 columnas
          crossAxisSpacing: 16.0,
          mainAxisSpacing: 16.0,
          childAspectRatio: 0.8, // Relación de aspecto para dejar espacio al nombre
        ),
        itemCount: animalData.length,
        itemBuilder: (context, index) {
          return _AnimalCard(
            name: animalData[index]['name']!,
            imagePath: animalData[index]['image']!, // Usa la ruta de tu lista actualizada
          );
        },
      ),
    );
  }
}

class _AnimalCard extends StatelessWidget {
  final String name;
  final String imagePath; // Ruta de la imagen local

  const _AnimalCard({required this.name, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Contenedor para el círculo con borde
        Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.teal, // Color de borde agradable
              width: 5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.teal.withOpacity(0.4),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipOval(
            // **IMPORTANTE: USAMOS Image.asset PARA IMÁGENES LOCALES**
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              // Si no se encuentra la imagen (ej: error en la ruta), mostramos un ícono
              errorBuilder: (context, error, stackTrace) => const Center(
                child: Icon(
                  Icons.image_not_supported_rounded,
                  size: 60,
                  color: Colors.red,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        // Nombre del animal con fuente diferente (Roboto Slab)
        Text(
          name,
          style: GoogleFonts.robotoSlab(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

// -----------------------------------------------------------------------------
// 3. PANTALLA FORMAS (FIGURAS GEOMÉTRICAS)
// -----------------------------------------------------------------------------

class ShapesScreen extends StatelessWidget {
  const ShapesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> shapes = [
      {'name': 'Círculo', 'color': Colors.redAccent, 'shape': BoxShape.circle, 'clipper': null},
      {'name': 'Cuadrado', 'color': Colors.blueAccent, 'shape': BoxShape.rectangle, 'clipper': null},
      {'name': 'Triángulo', 'color': Colors.green, 'shape': BoxShape.rectangle, 'clipper': TriangleClipper()},
      {'name': 'Rombo', 'color': Colors.orange, 'shape': BoxShape.rectangle, 'clipper': DiamondClipper()},
      {'name': 'Estrella', 'color': Colors.purple, 'shape': BoxShape.rectangle, 'clipper': StarClipper()},
      {'name': 'Pentágono', 'color': Colors.brown, 'shape': BoxShape.rectangle, 'clipper': PentagonClipper()},
    ];

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(20.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          crossAxisSpacing: 20.0,
          mainAxisSpacing: 20.0,
          childAspectRatio: 1.0, 
        ),
        itemCount: shapes.length,
        itemBuilder: (context, index) {
          final shape = shapes[index];
          return _ShapeCard(
            name: shape['name'],
            color: shape['color'],
            clipper: shape['clipper'],
            boxShape: shape['shape'],
          );
        },
      ),
    );
  }
}

class _ShapeCard extends StatelessWidget {
  final String name;
  final Color color;
  final CustomClipper<Path>? clipper;
  final BoxShape boxShape;

  const _ShapeCard({
    required this.name,
    required this.color,
    this.clipper,
    required this.boxShape,
  });

  @override
  Widget build(BuildContext context) {
    // Dimensiones de la figura
    const double size = 120.0;
    
    // Contenedor base de la figura.
    Widget shapeWidget = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withOpacity(0.2), // Fondo de la figura
        shape: boxShape,
        border: Border.all(color: color, width: 3), // Borde agradable
        borderRadius: boxShape == BoxShape.rectangle && clipper == null
            ? BorderRadius.circular(10) // Bordes redondeados para el cuadrado
            : null,
      ),
      child: Center(
        // Texto/Ícono en el centro para el borde
        child: Text(
          name[0], // Solo la primera letra del nombre
          style: TextStyle(
            color: color, 
            fontSize: 40, 
            fontWeight: FontWeight.bold
          ),
        ), 
      ),
    );

    // Si hay un CustomClipper (Triángulo, Rombo, Estrella, etc.), lo aplicamos
    if (clipper != null) {
      shapeWidget = ClipPath(
        clipper: clipper,
        child: shapeWidget,
      );
    }
    
    // Aplicamos un efecto de sombra para darle relieve
    shapeWidget = Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: shapeWidget,
    );

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        shapeWidget,
        const SizedBox(height: 10),
        // Nombre de la forma con fuente Fira Code (estilo técnico/geométrico)
        Text(
          name,
          style: GoogleFonts.firaCode(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}

// CustomClippers para formas irregulares (no necesitan corrección)
class TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width / 2, 0); 
    path.lineTo(size.width, size.height); 
    path.lineTo(0, size.height); 
    path.close();
    return path;
  }

  @override
  bool shouldReclip(TriangleClipper oldClipper) => false;
}

class DiamondClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(size.width, size.height / 2);
    path.lineTo(size.width / 2, size.height);
    path.lineTo(0, size.height / 2);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(DiamondClipper oldClipper) => false;
}

class StarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const double outerRadius = 60.0;
    const double innerRadius = 25.0;
    const int points = 5;
    final path = Path();
    final center = Offset(size.width / 2, size.height / 2);

    for (int i = 0; i < points * 2; i++) {
      double radius = i.isEven ? outerRadius : innerRadius;
      double angle = (pi / points) * i - (pi / 2); 

      final x = center.dx + radius * cos(angle);
      final y = center.dy + radius * sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    return path;
  }

  @override
  bool shouldReclip(StarClipper oldClipper) => false;
}

class PentagonClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const double radius = 60.0;
    const int sides = 5;
    final path = Path();
    final center = Offset(size.width / 2, size.height / 2);
    
    // Ángulo inicial ajustado para que la punta apunte hacia arriba
    double startAngle = -pi / 2;

    for (int i = 0; i <= sides; i++) {
      double angle = startAngle + (2 * pi / sides) * i;

      final x = center.dx + radius * cos(angle);
      final y = center.dy + radius * sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    return path;
  }

  @override
  bool shouldReclip(PentagonClipper oldClipper) => false;
}


// -----------------------------------------------------------------------------
// 4. PANTALLA EMOJIS (Corregida la sintaxis de Center)
// -----------------------------------------------------------------------------

class EmojisScreen extends StatelessWidget {
  const EmojisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> emojis = [
      {'emoji': '😊', 'name': 'Feliz'},
      {'emoji': '😎', 'name': 'Genial'},
      {'emoji': '😂', 'name': 'Risa'},
      {'emoji': '🤔', 'name': 'Pensativo'},
      {'emoji': '😮', 'name': 'Sorprendido'},
      {'emoji': '🥳', 'name': 'Fiesta'},
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFFFFDE7), // Amarillo muy claro para el fondo de emojis
      ),
      padding: const EdgeInsets.all(20.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          crossAxisSpacing: 20.0,
          mainAxisSpacing: 20.0,
          childAspectRatio: 1.0, 
        ),
        itemCount: emojis.length,
        itemBuilder: (context, index) {
          final emojiData = emojis[index];
          return _EmojiCard(
            emoji: emojiData['emoji']!,
            name: emojiData['name']!,
          );
        },
      ),
    );
  }
}

class _EmojiCard extends StatelessWidget {
  final String emoji;
  final String name;

  const _EmojiCard({required this.emoji, required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Contenedor para el emoji con borde
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20), // Bordes redondeados
            border: Border.all(
              color: Colors.amber, // Borde de color cálido
              width: 4,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.amber.withOpacity(0.5),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          // CORRECCIÓN APLICADA AQUÍ: Center(child: ...) es la forma correcta.
          child: Center(
            child: Text(
              emoji,
              style: const TextStyle(fontSize: 70), // Tamaño grande para el emoji
            ),
          ),
        ),
        const SizedBox(height: 10),
        // Nombre del emoji con fuente Fira Code
        Text(
          name,
          style: GoogleFonts.firaCode(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
