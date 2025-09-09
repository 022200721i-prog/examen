import 'package:flutter/material.dart';

class ProductTab extends StatefulWidget {
  final String imagePath;
  final Future<String> Function() onDescriptionPressed;

  const ProductTab({
    super.key,
    required this.imagePath,
    required this.onDescriptionPressed,
  });

  @override
  State<ProductTab> createState() => _ProductTabState();
}

class _ProductTabState extends State<ProductTab> {
  String _description = 'Presiona "Descripción" para cargar los detalles del producto';

  void _loadDescription() async {
    final description = await widget.onDescriptionPressed();
    setState(() {
      _description = description;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Image.asset(
            widget.imagePath,
            width: 200,
            height: 200,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _loadDescription,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
            child: const Text('Descripción'),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              child: Text(
                _description,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.justify,
              ),
            ),
          ),
        ],
      ),
    );
  }
}