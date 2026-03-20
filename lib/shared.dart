import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> guardarDato(String clave, String valor) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(clave, valor);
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

Widget input(
  TextEditingController controller,
  String label, {
  Function()? onChanged,
}) {
  return TextFormField(
    controller: controller,
    keyboardType: const TextInputType.numberWithOptions(decimal: true),

    textAlign: TextAlign.center,
    onEditingComplete: onChanged,
    onChanged: (val) {
      if (onChanged != null) onChanged();
    },
    decoration: InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
    ),
  );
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
            Text(
              '$label:',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(width: 8),
            Text(
              value.isEmpty ? '--' : value,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
