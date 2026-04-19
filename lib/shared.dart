import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> guardarDato(String clave, String valor) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(clave, valor);
}

Future<void> guardarHistorico(List<String> valores) async {
  final prefs = await SharedPreferences.getInstance();

  // 🔹 1. Crear mapa con todos los valores actuales
  final Map<String, dynamic> registro = {
    'fecha': DateTime.now().toIso8601String(),

    'f1.1': valores[0],
    'f1.2': valores[1],
    'f1.3': valores[2],

    'f2.1': valores[3],
    'f2.2': valores[4],
    'f2.3': valores[5],

    'f3.1': valores[6],
    'f3.2': valores[7],
    'f3.3': valores[8],

    'f4.1': valores[9],
    'f4.2': valores[10],
    'f4.3': valores[11],

    'f5.1': valores[12],
    'f5.2': valores[13],
    'f5.3': valores[14],

    't1': valores[15],
    't2': valores[16],
    't3': valores[17],
    't4': valores[18],
  };

  // 🔹 2. Obtener histórico actual
  List<String> historico = prefs.getStringList('historico') ?? [];

  // 🔹 3. Añadir nuevo registro (convertido a JSON)
  historico.add(jsonEncode(registro));

  // 🔹 4. Guardar lista actualizada
  await prefs.setStringList('historico', historico);
}

Future<List<Map<String, dynamic>>> leerHistorico() async {
  final prefs = await SharedPreferences.getInstance();

  final List<String> historico = prefs.getStringList('historico') ?? [];

  return historico.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();
}

Future<String?> leerDato(String clave) async {
  final prefs = await SharedPreferences.getInstance();
  String defaultValue = '1';
  if (clave == 'factorSensibilidad') defaultValue = '50';
  if (clave == 'hidratosRacion') defaultValue = '10';
  if (clave == 'glucosaObjetivo') defaultValue = '100';
  if (clave == 'glucosaDeporte') defaultValue = '50';
  return (prefs.getString(clave) ?? defaultValue).toString().replaceAll(
    ',',
    '.',
  );
}

Widget inputText(
  BuildContext context,
  TextEditingController controller,
  String label, {
  Function()? onChanged,
}) {
  return TextFormField(
    controller: controller,
    textAlign: TextAlign.center,
    style: const TextStyle(fontWeight: FontWeight.w600),
    decoration: InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.deepPurple),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      filled: true,
      fillColor: Colors.purple.shade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey, width: 0.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.deepPurple, width: 0.5),
      ),
    ),
  );
}

Widget input(
  BuildContext context,
  TextEditingController controller,
  double paso,
  int max,
  String label, {
  Function()? onChanged,
}) {
  return GestureDetector(
    onTap: () => _mostrarSelector(context, controller, max, onChanged),
    child: AbsorbPointer(
      child: TextFormField(
        controller: controller,
        textAlign: TextAlign.center,
        style: const TextStyle(fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.deepPurple),
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 8,
            horizontal: 8,
          ),
          filled: true,
          fillColor: Colors.purple.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey, width: 0.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.deepPurple, width: 0.5),
          ),
        ),
      ),
    ),
  );
}

void _mostrarSelector(
  BuildContext context,
  TextEditingController controller,
  int max,
  Function()? onChanged,
) {
  double valor = double.tryParse(controller.text) ?? 0.0;

  List<double> pasos = [0.1, 0.5, 1, 10];
  double pasoActual = pasos[2]; // por defecto 1

  showDialog(
    context: context,
    barrierDismissible: true,
    barrierColor: Colors.black.withValues(alpha: 0.3),
    builder: (_) {
      return StatefulBuilder(
        builder: (context, setState) {
          int totalItems = (max / pasoActual).round();
          int initialIndex = (valor / pasoActual).round().clamp(0, totalItems);

          FixedExtentScrollController scrollController =
              FixedExtentScrollController(initialItem: initialIndex);

          return Dialog(
            insetPadding: const EdgeInsets.all(20), // 👈 margen exterior
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 700),
              child: Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                  gradient: LinearGradient(
                    colors: [Color(0xFFEDE7F6), Color(0xFFD1C4E9)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisSize: MainAxisSize.min, // 👈 clave
                    children: [
                      const SizedBox(height: 10),

                      const Text(
                        "Selecciona cantidad",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),

                      const Divider(),

                      // 🔹 BOTONES
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: pasos.map((p) {
                          bool activo = p == pasoActual;

                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: ChoiceChip(
                              label: Text("x$p"),
                              selected: activo,
                              onSelected: (_) {
                                setState(() {
                                  // 🔹 1. Obtener valor REAL desde la ruleta
                                  int currentIndex =
                                      scrollController.selectedItem;
                                  double valorActual =
                                      currentIndex * pasoActual;

                                  // 🔹 2. Cambiar paso
                                  pasoActual = p;

                                  // 🔹 3. Recalcular índice con el nuevo paso
                                  int totalItems = (max / pasoActual).round();
                                  int newIndex = (valorActual / pasoActual)
                                      .round()
                                      .clamp(0, totalItems);

                                  // 🔹 4. Actualizar valor
                                  valor = newIndex * pasoActual;

                                  controller.text = valor.toStringAsFixed(
                                    _decimales(pasoActual),
                                  );

                                  // 🔥 5. Mover ruleta
                                  scrollController.jumpToItem(newIndex);
                                });
                              },
                            ),
                          );
                        }).toList(),
                      ),

                      const Divider(),

                      // 🔹 RULETA
                      SizedBox(
                        height: 200,
                        child: CupertinoPicker(
                          scrollController: scrollController,
                          itemExtent: 40,
                          onSelectedItemChanged: (index) {
                            valor = index * pasoActual;

                            controller.text = valor.toStringAsFixed(
                              _decimales(pasoActual),
                            );
                          },
                          children: List.generate(totalItems + 1, (index) {
                            double v = index * pasoActual;
                            return Center(
                              child: Text(
                                v.toStringAsFixed(_decimales(pasoActual)),
                              ),
                            );
                          }),
                        ),
                      ),

                      const Divider(),

                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("Cancelar"),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                ),
                                onPressed: () {
                                  Navigator.pop(context);
                                  if (onChanged != null) onChanged();
                                },
                                child: const Text(
                                  "OK",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

int _decimales(double paso) {
  String text = paso.toString();
  if (text.contains(".")) {
    return text.split(".")[1].length;
  }
  return 0;
}

class RatioCard extends StatelessWidget {
  final String label;
  final String value;

  const RatioCard({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$label:', style: const TextStyle(color: Colors.grey)),
            const SizedBox(width: 8),
            Text(
              value.isEmpty ? '--' : value,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

double getValue(TextEditingController c) {
  return double.tryParse(c.text.replaceAll(',', '.')) ?? 0;
}

double safeValue(TextEditingController c) {
  final v = double.tryParse(c.text.replaceAll(',', '.'));
  return (v == null || v.isNaN || v.isInfinite) ? 0 : v;
}

int getRatioByTime([DateTime? now]) {
  now ??= DateTime.now(); // usa la hora actual si no se pasa ninguna
  final hour = now.hour;

  if (hour >= 7 && hour < 10) return 1; // Desayuno
  if (hour >= 10 && hour < 13) return 2; // Almuerzo / media mañana
  if (hour >= 13 && hour < 16) return 3; // Comida
  if (hour >= 16 && hour < 19) return 4; // Merienda
  if (hour >= 19 && hour < 23) return 5; // Cena

  return 1; // por defecto
}

double roundHalf(double value) {
  return (value * 2).floor() / 2;
}

double calcularCorreccion(double glucosa, double objetivo, double factor) {
  if (factor <= 0) return 0;
  return (glucosa - objetivo) / factor;
}

double calcularRaciones(double raciones, double ratio) {
  if (ratio <= 0) return 0;
  return raciones * ratio;
}
