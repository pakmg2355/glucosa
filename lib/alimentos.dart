import 'package:flutter/material.dart';
import 'package:glucosayraciones/openfoodapi.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class BuscadorAlimentos extends StatefulWidget {
  const BuscadorAlimentos({super.key});

  @override
  State<BuscadorAlimentos> createState() => _BuscadorAlimentosState();
}

class _BuscadorAlimentosState extends State<BuscadorAlimentos> {
  final TextEditingController controller = TextEditingController();
  Future<List<Producto>>? _futureProductos;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<List<Producto>> buscarProductos(String query) async {
    if (query.isEmpty) return [];

    final url = Uri.parse(
      'https://world.openfoodfacts.org/cgi/search.pl?search_terms=$query&search_simple=1&action=process&json=1&page_size=20',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List productosJson = data['products'];

      final filtrados = productosJson.where((p) {
        final nombre = (p['product_name'] ?? '').toString().toLowerCase();
        return nombre.contains(query.toLowerCase());
      }).toList();

      return filtrados.map((p) => Producto.fromJson(p)).toList();
    }

    return [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('world.openfoodfacts.org'),
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 800),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/fondo.jpg"),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFEDE7F6),
              gradient: const LinearGradient(
                colors: [Color(0xFFEDE7F6), Color(0xFFD1C4E9)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              children: [
                // 🔍 Buscador
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller,
                        decoration: InputDecoration(
                          hintText: "Ej: arroz, pan, yogur...",
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onEditingComplete: () {
                          setState(() {
                            _futureProductos = buscarProductos(controller.text);
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _futureProductos = buscarProductos(controller.text);
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        iconColor: Colors.white,
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.all(14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Icon(Icons.search),
                    ),
                  ],
                ),

                const Divider(),

                // 📋 Lista (SIN SingleChildScrollView)
                Expanded(
                  child: FutureBuilder<List<Producto>>(
                    future: _futureProductos,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (snapshot.hasError) {
                        return buildMessage(
                          icon: Icons.error_outline,
                          text: "Servidores ocupados, inténtalo mas tarde...",
                          color: Colors.red,
                        );
                      }

                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return buildMessage(
                          icon: Icons.search_off,
                          text: "Sin resultados",
                          color: Colors.grey,
                        );
                      }

                      final productos = snapshot.data!;

                      return ListView.builder(
                        itemCount: productos.length,
                        itemBuilder: (context, index) {
                          final p = productos[index];

                          return GestureDetector(
                            onTap: () => _mostrarDetalle(context, p),
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.horizontal(
                                      left: Radius.circular(18),
                                    ),
                                    child: p.imageUrl.isNotEmpty
                                        ? Image.network(
                                            p.imageUrl,
                                            width: 90,
                                            height: 90,
                                            fit: BoxFit.cover,
                                          )
                                        : Container(
                                            width: 90,
                                            height: 90,
                                            color: Colors.grey.shade200,
                                            child: const Icon(Icons.fastfood),
                                          ),
                                  ),

                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            p.nombre,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            p.marca,
                                            style: TextStyle(
                                              color: Colors.grey.shade600,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Wrap(
                                            spacing: 6,
                                            children: [
                                              _chip(
                                                "HC ${p.hidratosCarbono.toStringAsFixed(1)}g",
                                                Colors.black,
                                              ),
                                              _chip(
                                                "Az ${p.azucares.toStringAsFixed(1)}g",
                                                Colors.redAccent,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildMessage({
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 48, color: color.withValues(alpha: 0.8)),
          const SizedBox(height: 12),
          Text(
            text,
            style: TextStyle(
              fontSize: 16,
              color: color,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // 🎨 Chip bonito
  Widget _chip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
    );
  }

  // 📊 Dialog mejorado
  void _mostrarDetalle(BuildContext context, Producto p) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titlePadding: EdgeInsets.zero,
        title: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            gradient: LinearGradient(
              colors: [
                Colors.orange.withValues(alpha: 0.15),
                Colors.red.withValues(alpha: 0.1),
              ],
            ),
          ),
          child: Row(
            children: [
              // 🖼 Mini imagen
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: p.imageUrl.isNotEmpty
                    ? Image.network(
                        p.imageUrl,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        width: 60,
                        height: 60,
                        color: Colors.grey.shade200,
                        child: const Icon(Icons.fastfood),
                      ),
              ),

              const SizedBox(width: 12),

              // 📝 Nombre + marca
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.nombre,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      p.marca,
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 📷 Imagen grande
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: AspectRatio(
                  aspectRatio: 1.5, // 👈 importante
                  child: p.imageUrl.isNotEmpty
                      ? Image.network(p.imageUrl, fit: BoxFit.cover)
                      : Container(
                          color: Colors.grey.shade200,
                          child: const Center(
                            child: Icon(Icons.fastfood, size: 40),
                          ),
                        ),
                ),
              ),

              const Divider(),

              Text(
                "Valores por 100g",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade700,
                ),
              ),

              const Divider(),

              // 🧠 Chips (como querías)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _chip(
                    "HID ${p.hidratosCarbono.toStringAsFixed(1)}g",
                    Colors.black,
                  ),
                  _chip(
                    "AZU ${p.azucares.toStringAsFixed(1)}g",
                    Colors.redAccent,
                  ),
                  _chip(
                    "PRO ${p.proteinas.toStringAsFixed(1)}g",
                    Colors.blueAccent,
                  ),
                  _chip("GRA ${p.grasa.toStringAsFixed(1)}g", Colors.purple),
                  _chip("SAL ${p.sal.toStringAsFixed(1)}g", Colors.pinkAccent),
                ],
              ),
            ],
          ),
        ),

        actions: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
              gradient: LinearGradient(
                colors: [
                  Colors.orange.withValues(alpha: 0.15),
                  Colors.red.withValues(alpha: 0.1),
                ],
              ),
            ),
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cerrar"),
            ),
          ),
        ],
      ),
    );
  }
}
