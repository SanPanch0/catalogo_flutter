import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'home_screen.dart';


class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});


  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}


class _CatalogScreenState extends State<CatalogScreen> {
  String descripcionDamas = "";
  String descripcionCaballeros = "";


  @override
  void initState() {
    super.initState();
    loadText();
  }


  Future<void> loadText() async {
    final damas = await rootBundle.loadString("assets/damas.txt");
    final caballeros = await rootBundle.loadString("assets/caballeros.txt");
    setState(() {
      descripcionDamas = damas;
      descripcionCaballeros = caballeros;
    });
  }


  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Catálogo Virtual",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.deepPurple,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.woman), text: "Damas"),
              Tab(icon: Icon(Icons.man), text: "Caballeros"),
            ],
          ),
        ),
        body: Container(
          color: Colors.grey[100],
          child: TabBarView(
            children: [
              _buildCatalogItem("assets/damas.png", descripcionDamas),
              _buildCatalogItem("assets/caballeros.png", descripcionCaballeros),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          color: Colors.deepPurple,
          padding: const EdgeInsets.all(12),
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.deepPurple,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
                    (route) => false,
              );
            },
            icon: const Icon(Icons.arrow_back),
            label: const Text("Volver al inicio"),
          ),
        ),
      ),
    );
  }


  Widget _buildCatalogItem(String imagePath, String descripcion) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    imagePath,
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.image_not_supported, size: 80),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                flex: 2,
                child: descripcion.isEmpty
                    ? const Center(
                  child: CircularProgressIndicator(),
                )
                    : Text(
                  descripcion,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.5,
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
