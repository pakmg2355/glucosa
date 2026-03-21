import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// =====================
// Modelo Producto
// =====================
class Producto {
  // Datos básicos
  final String nombre;
  final String marca;
  final String codigoBarras;
  final String imageUrl;
  final String categorias;
  final String paises;

  // Nutrientes por 100g
  final double energiaKcal;
  final double energiaKj;
  final double grasa;
  final double grasaSaturada;
  final double hidratosCarbono;
  final double azucares;
  final double fibra;
  final double proteinas;
  final double sal;
  final double sodio;

  // Otros posibles nutrientes
  final double colesterol;
  final double acidosGrasosMonoinsaturados;
  final double acidosGrasosPoliinsaturados;

  Producto({
    required this.nombre,
    required this.marca,
    required this.codigoBarras,
    required this.imageUrl,
    required this.categorias,
    required this.paises,
    required this.energiaKcal,
    required this.energiaKj,
    required this.grasa,
    required this.grasaSaturada,
    required this.hidratosCarbono,
    required this.azucares,
    required this.fibra,
    required this.proteinas,
    required this.sal,
    required this.sodio,
    this.colesterol = 0,
    this.acidosGrasosMonoinsaturados = 0,
    this.acidosGrasosPoliinsaturados = 0,
  });

  factory Producto.fromJson(Map<String, dynamic> json) {
    final nutriments = json['nutriments'] ?? {};

    double parseDouble(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value.toDouble();
      if (value is double) return value;
      if (value is String) return double.tryParse(value) ?? 0;
      return 0;
    }

    return Producto(
      nombre: json['product_name'] ?? '',
      marca: json['brands'] ?? '',
      codigoBarras: json['code'] ?? '',
      imageUrl: json['image_front_url'] ?? '',
      categorias: json['categories'] ?? '',
      paises: json['countries'] ?? '',
      energiaKcal: parseDouble(nutriments['energy-kcal_100g']),
      energiaKj: parseDouble(nutriments['energy_100g']),
      grasa: parseDouble(nutriments['fat_100g']),
      grasaSaturada: parseDouble(nutriments['saturated-fat_100g']),
      hidratosCarbono: parseDouble(nutriments['carbohydrates_100g']),
      azucares: parseDouble(nutriments['sugars_100g']),
      fibra: parseDouble(nutriments['fiber_100g']),
      proteinas: parseDouble(nutriments['proteins_100g']),
      sal: parseDouble(nutriments['salt_100g']),
      sodio: parseDouble(nutriments['sodium_100g']),
      colesterol: parseDouble(nutriments['cholesterol_100g']),
      acidosGrasosMonoinsaturados: parseDouble(
        nutriments['monounsaturated-fat_100g'],
      ),
      acidosGrasosPoliinsaturados: parseDouble(
        nutriments['polyunsaturated-fat_100g'],
      ),
    );
  }
}

Future<List<Producto>> buscarProductos(String query) async {
  if (query.isEmpty) return [];

  final url = Uri.parse(
    'https://world.openfoodfacts.org/cgi/search.pl?search_terms=$query&fields=product_name,brands,nutrition_grades,code&json=1&page_size=20',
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
