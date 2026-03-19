import 'package:flutter/material.dart';
import 'package:glucosayraciones/shared.dart';

class Ratios extends StatefulWidget {
  const Ratios({super.key, required this.title});

  final String title;

  @override
  State<Ratios> createState() => _RatiosState();
}

class _RatiosState extends State<Ratios> {
  TextEditingController ratioDesayunoController = TextEditingController();
  TextEditingController ratioAlmuerzoController = TextEditingController();
  TextEditingController ratioComidaController = TextEditingController();
  TextEditingController ratioMeriendaController = TextEditingController();
  TextEditingController ratioCenaController = TextEditingController();
  TextEditingController factorSensibilidadController = TextEditingController();
  TextEditingController glucosaObjetivoController = TextEditingController();
  TextEditingController glucosaDeporteController = TextEditingController();
  TextEditingController hidratosRacionController = TextEditingController();

  void leerDatosGuardados() {
    setState(() {
      leerDato('ratioDesayuno').then((d) {
        setState(() {
          ratioDesayunoController.text = d!;
        });
      });
      leerDato('ratioAlmuerzo').then((d) {
        setState(() {
          ratioAlmuerzoController.text = d!;
        });
      });
      leerDato('ratioComida').then((d) {
        setState(() {
          ratioComidaController.text = d!;
        });
      });
      leerDato('ratioMerienda').then((d) {
        setState(() {
          ratioMeriendaController.text = d!;
        });
      });
      leerDato('ratioCena').then((d) {
        setState(() {
          ratioCenaController.text = d!;
        });
      });
      leerDato('factorSensibilidad').then((d) {
        setState(() {
          factorSensibilidadController.text = d!;
        });
      });
      leerDato('glucosaObjetivo').then((d) {
        setState(() {
          glucosaObjetivoController.text = d!;
        });
      });
      leerDato('hidratosRacion').then((d) {
        setState(() {
          hidratosRacionController.text = d!;
        });
      });
      leerDato('glucosaDeporte').then((d) {
        setState(() {
          glucosaDeporteController.text = d!;
        });
      });
    });
  }

  void guardarDatos() {
    guardarDato('ratioDesayuno', ratioDesayunoController.text);
    guardarDato('ratioAlmuerzo', ratioAlmuerzoController.text);
    guardarDato('ratioComida', ratioComidaController.text);
    guardarDato('ratioMerienda', ratioMeriendaController.text);
    guardarDato('ratioCena', ratioCenaController.text);
    guardarDato('factorSensibilidad', factorSensibilidadController.text);
    guardarDato('glucosaObjetivo', glucosaObjetivoController.text);
    guardarDato('hidratosRacion', hidratosRacionController.text);
    guardarDato('glucosaDeporte', glucosaDeporteController.text);
  }

  @override
  void initState() {
    super.initState();

    leerDatosGuardados();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.pink, Colors.white],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ratios', style: Theme.of(context).textTheme.titleMedium),
                Padding(padding: EdgeInsets.all(10)),
                Row(
                  children: [
                    Expanded(
                      child: input(ratioDesayunoController, 'Ratio Desayuno'),
                    ),
                  ],
                ),
                Padding(padding: EdgeInsets.all(10)),

                Row(
                  children: [
                    Expanded(
                      child: input(ratioAlmuerzoController, 'Ratio Almuerzo'),
                    ),
                  ],
                ),
                Padding(padding: EdgeInsets.all(10)),

                Row(
                  children: [
                    Expanded(
                      child: input(ratioComidaController, 'Ratio Comida'),
                    ),
                  ],
                ),
                Padding(padding: EdgeInsets.all(10)),

                Row(
                  children: [
                    Expanded(
                      child: input(ratioMeriendaController, 'Ratio Merienda'),
                    ),
                  ],
                ),
                Padding(padding: EdgeInsets.all(10)),

                Row(
                  children: [
                    Expanded(child: input(ratioCenaController, 'Ratio Cena')),
                  ],
                ),
                Padding(padding: EdgeInsets.all(10)),

                Row(
                  children: [
                    Expanded(
                      child: input(
                        factorSensibilidadController,
                        'Factor Sensibilidad',
                      ),
                    ),
                  ],
                ),
                Padding(padding: EdgeInsets.all(10)),
                Row(
                  children: [
                    Expanded(
                      child: input(
                        glucosaObjetivoController,
                        'Glucosa Objetivo',
                      ),
                    ),
                  ],
                ),
                Padding(padding: EdgeInsets.all(10)),
                Row(
                  children: [
                    Expanded(
                      child: input(
                        glucosaDeporteController,
                        'Glucosa Objetivo Deporte (suma)',
                      ),
                    ),
                  ],
                ),
                Padding(padding: EdgeInsets.all(10)),
                Row(
                  children: [
                    Expanded(
                      child: input(
                        hidratosRacionController,
                        'Hidratos - Ración',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            FloatingActionButton(
              onPressed: () {
                guardarDatos();
              },
              child: Icon(Icons.save),
            ),
          ],
        ),
      ),
    );
  }
}
