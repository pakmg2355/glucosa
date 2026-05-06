import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HistoricoPage extends StatefulWidget {
  const HistoricoPage({super.key});

  @override
  State<HistoricoPage> createState() => _HistoricoPageState();
}

class _HistoricoPageState extends State<HistoricoPage> {
  List<Map<String, dynamic>> historico = [];

  @override
  void initState() {
    super.initState();
    cargarHistorico();
  }

  Future<void> cargarHistorico() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> data = prefs.getStringList('historico') ?? [];

    setState(() {
      historico = data
          .map((e) => jsonDecode(e) as Map<String, dynamic>)
          .toList()
          .reversed
          .toList(); // más reciente primero
    });
  }

  Future<void> borrarRegistro(int index) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> data = prefs.getStringList('historico') ?? [];

    // invertir para coincidir con la UI
    List<String> invertida = data.reversed.toList();

    invertida.removeAt(index);

    // volver a guardar en orden original
    await prefs.setStringList('historico', invertida.reversed.toList());

    cargarHistorico();
  }

  String formatearFecha(String iso) {
    final date = DateTime.tryParse(iso);
    if (date == null) return '';

    return "${date.day.toString().padLeft(2, '0')}/"
        "${date.month.toString().padLeft(2, '0')}/"
        "${date.year} "
        "${date.hour.toString().padLeft(2, '0')}:"
        "${date.minute.toString().padLeft(2, '0')}";
  }

  Widget buildItem(Map<String, dynamic> item, int index) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: ExpansionTile(
        title: Text(
          formatearFecha(item['fecha'] ?? ''),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(),
                Text("Gramos x 100: ${item['f1.1'] ?? ''}"),
                Text("Gramos pesados: ${item['f1.2'] ?? ''}"),
                Text("Raciones: ${item['f1.3'] ?? ''}"),
                const Divider(),
                Text("Gramos x 100: ${item['f2.1'] ?? ''}"),
                Text("Gramos pesados: ${item['f2.2'] ?? ''}"),
                Text("Raciones: ${item['f2.3'] ?? ''}"),
                const Divider(),
                Text("Gramos x 100: ${item['f3.1'] ?? ''}"),
                Text("Gramos pesados: ${item['f3.2'] ?? ''}"),
                Text("Raciones: ${item['f3.3'] ?? ''}"),
                const Divider(),
                Text("Gramos x 100: ${item['f4.1'] ?? ''}"),
                Text("Gramos pesados: ${item['f4.2'] ?? ''}"),
                Text("Raciones: ${item['f4.3'] ?? ''}"),
                const Divider(),
                Text("Gramos x 100: ${item['f5.1'] ?? ''}"),
                Text("Gramos pesados: ${item['f5.2'] ?? ''}"),
                Text("Raciones: ${item['f5.3'] ?? ''}"),
                const Divider(),
                Text("Total Pesados: ${item['t1'] ?? ''}"),
                Text("Total Raciones: ${item['t2'] ?? ''}"),
                Text("Comentarios: ${item['t3'] ?? ''}"),
                Text("Insulina: ${item['t4'] ?? ''}"),

                const SizedBox(height: 10),

                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.delete, color: Colors.white),
                    label: const Text(
                      'Eliminar registro',
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                    ),
                    onPressed: () async {
                      final confirmar = await showDialog<bool>(
                        context: context,
                        builder: (_) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          title: Column(
                            children: [
                              Row(
                                children: const [
                                  Icon(
                                    Icons.warning_amber_rounded,
                                    color: Colors.red,
                                  ),
                                  SizedBox(width: 8),
                                  Text('Eliminar registro'),
                                ],
                              ),
                              const Divider(),
                            ],
                          ),
                          content: const Text(
                            '¿Seguro que quieres eliminar este registro?',
                            style: TextStyle(fontSize: 15),
                          ),

                          actionsPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          actions: [
                            TextButton(
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.blue,
                              ),
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Cancelar'),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('Eliminar'),
                            ),
                          ],
                        ),
                      );

                      if (confirmar == true) {
                        borrarRegistro(index);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> borrarHistorico() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('historico');
    setState(() {
      historico.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Histórico'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: historico.isEmpty
          ? const Center(child: Text('No hay datos aún'))
          : ListView.builder(
              itemCount: historico.length,
              itemBuilder: (context, index) {
                return buildItem(historico[index], index);
              },
            ),
    );
  }
}
