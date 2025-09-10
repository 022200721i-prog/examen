// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

void main() {
  runApp(const CatalogoApp());
}

class CatalogoApp extends StatelessWidget {
  const CatalogoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo Virtual',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

/// Pantalla de Inicio
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Bienvenido a mi catalogo virtual',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  // Navega a la pantalla del catálogo
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const CatalogScreen()),
                  );
                },
                child: const Text('Ingresar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pantalla Catálogo con TabBar (Damas / Caballeros)
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  String _loadedDescription = ''; // descripción cargada cuando el usuario toca "Descripción"

  // Función para cargar archivo .txt desde assets
  Future<void> _loadDescription(String assetPath) async {
    try {
      final text = await rootBundle.loadString(assetPath);
      setState(() {
        _loadedDescription = text;
      });
      // Mostrar en diálogo
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Descripción del producto'),
            content: SingleChildScrollView(child: Text(text)),
            actions: [
              TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cerrar')),
            ],
          ),
        );
      }
    } catch (e) {
      // Manejo de error simple
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al cargar la descripción: $e')),
        );
      }
    }
  }

  // Widget auxiliar para cada pestaña
  Widget _productTab({
    required String imageAsset,
    required String txtAssetPath,
    required String productLabel,
  }) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          // Fila con imagen y descripción (tap para cargar)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagen del producto
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    imageAsset,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(child: Text('Imagen no encontrada'));
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Descripción (tappable)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      productLabel,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: () {
                        // Al tocar "Descripción" se carga desde archivo .txt
                        _loadDescription(txtAssetPath);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.blue.shade100),
                        ),
                        child: const Text(
                          'Descripción',
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Si ya se cargó algo, mostramos un resumen (opcional)
                    if (_loadedDescription.isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 8),
                          const Text('Descripción cargada (resumen):', style: TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text(
                            _loadedDescription.length > 140
                                ? _loadedDescription.substring(0, 140) + '...'
                                : _loadedDescription,
                            style: const TextStyle(fontSize: 13),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
          // Espacio adicional si quieres añadir más información
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Catálogo'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Damas'),
              Tab(text: 'Caballeros'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Pestaña Damas
            _productTab(
              imageAsset: 'assets/images/damas.jpg',
              txtAssetPath: 'assets/descriptions/damas_desc.txt',
              productLabel: 'Producto - Damas',
            ),
            // Pestaña Caballeros
            _productTab(
              imageAsset: 'assets/images/caballeros.jpg',
              txtAssetPath: 'assets/descriptions/caballeros_desc.txt',
              productLabel: 'Producto - Caballeros',
            ),
          ],
        ),
        // Botón inferior para regresar a Inicio
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ElevatedButton(
              onPressed: () {
                // Regresa a pantalla de inicio
                Navigator.of(context).pop();
              },
              child: const Text('Regresar a Inicio'),
            ),
          ),
        ),
      ),
    );
  }
}
