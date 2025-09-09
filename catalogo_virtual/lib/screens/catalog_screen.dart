import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../widgets/product_tab.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<String> _loadDescription(String fileName) async {
    try {
      return await rootBundle.loadString('assets/texts/$fileName');
    } catch (e) {
      return 'Error al cargar la descripción: $e';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Productos'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Damas'),
            Tab(text: 'Caballeros'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          ProductTab(
            imagePath: 'assets/images/damas.jpg',
            onDescriptionPressed: () => _loadDescription('damas.txt'),
          ),
          ProductTab(
            imagePath: 'assets/images/caballeros.jpg',
            onDescriptionPressed: () => _loadDescription('caballeros.txt'),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 15),
          ),
          child: const Text('Regresar a Inicio', style: TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}