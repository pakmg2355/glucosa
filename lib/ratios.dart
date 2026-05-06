import 'package:flutter/material.dart';
import 'package:glucosayraciones/mensaje.dart';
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
          ratioDesayunoController.text = (d!).toString().replaceAll(',', '.');
        });
      });
      leerDato('ratioAlmuerzo').then((d) {
        setState(() {
          ratioAlmuerzoController.text = (d!).toString().replaceAll(',', '.');
        });
      });
      leerDato('ratioComida').then((d) {
        setState(() {
          ratioComidaController.text = (d!).toString().replaceAll(',', '.');
        });
      });
      leerDato('ratioMerienda').then((d) {
        setState(() {
          ratioMeriendaController.text = (d!).toString().replaceAll(',', '.');
        });
      });
      leerDato('ratioCena').then((d) {
        setState(() {
          ratioCenaController.text = (d!).toString().replaceAll(',', '.');
        });
      });
      leerDato('factorSensibilidad').then((d) {
        setState(() {
          factorSensibilidadController.text = (d!).toString().replaceAll(
            ',',
            '.',
          );
        });
      });
      leerDato('glucosaObjetivo').then((d) {
        setState(() {
          glucosaObjetivoController.text = (d!).toString().replaceAll(',', '.');
        });
      });
      leerDato('hidratosRacion').then((d) {
        setState(() {
          hidratosRacionController.text = (d!).toString().replaceAll(',', '.');
        });
      });
      leerDato('glucosaDeporte').then((d) {
        setState(() {
          glucosaDeporteController.text = (d!).toString().replaceAll(',', '.');
        });
      });
    });
  }

  void guardarDatos() {
    guardarDato(
      'ratioDesayuno',
      ratioDesayunoController.text.toString().replaceAll(',', '.'),
    );
    guardarDato(
      'ratioAlmuerzo',
      ratioAlmuerzoController.text.toString().replaceAll(',', '.'),
    );
    guardarDato(
      'ratioComida',
      ratioComidaController.text.toString().replaceAll(',', '.'),
    );
    guardarDato(
      'ratioMerienda',
      ratioMeriendaController.text.toString().replaceAll(',', '.'),
    );
    guardarDato(
      'ratioCena',
      ratioCenaController.text.toString().replaceAll(',', '.'),
    );
    guardarDato(
      'factorSensibilidad',
      factorSensibilidadController.text.toString().replaceAll(',', '.'),
    );
    guardarDato(
      'glucosaObjetivo',
      glucosaObjetivoController.text.toString().replaceAll(',', '.'),
    );
    guardarDato(
      'hidratosRacion',
      hidratosRacionController.text.toString().replaceAll(',', '.'),
    );
    guardarDato(
      'glucosaDeporte',
      glucosaDeporteController.text.toString().replaceAll(',', '.'),
    );

    mostrarDialogoFlotante(
      context,
      texto: 'Ratios Guardados',
      icono: Icons.check,
    );
  }

  @override
  void initState() {
    super.initState();

    leerDatosGuardados();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Row(children: [Text(widget.title)]),
      ),
      body: Center(
        child: Container(
          constraints: BoxConstraints(maxWidth: 800),
          decoration: BoxDecoration(
            color: Colors.grey,
            image: DecorationImage(
              image: AssetImage("assets/fondo.jpg"),
              fit: BoxFit.cover,
            ),
          ),
          padding: EdgeInsets.all(20),
          alignment: AlignmentGeometry.topCenter,
          child: Center(
            child: IntrinsicHeight(
              child: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                  border: Border.all(color: Colors.black),
                  color: const Color.fromARGB(255, 224, 224, 224),
                  gradient: LinearGradient(
                    colors: [Color(0xFFEDE7F6), Color(0xFFD1C4E9)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 600),
                  child: SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: MediaQuery.of(context).size.height * 0.50,
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Ratios',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Padding(padding: EdgeInsets.all(10)),
                            Row(
                              children: [
                                Expanded(
                                  child: input(
                                    context,
                                    ratioDesayunoController,
                                    0.1,
                                    10,
                                    'Ratio Desayuno',
                                  ),
                                ),
                              ],
                            ),
                            Padding(padding: EdgeInsets.all(10)),

                            Row(
                              children: [
                                Expanded(
                                  child: input(
                                    context,
                                    ratioAlmuerzoController,
                                    0.1,
                                    10,
                                    'Ratio Almuerzo',
                                  ),
                                ),
                              ],
                            ),
                            Padding(padding: EdgeInsets.all(10)),

                            Row(
                              children: [
                                Expanded(
                                  child: input(
                                    context,
                                    ratioComidaController,
                                    0.1,
                                    10,
                                    'Ratio Comida',
                                  ),
                                ),
                              ],
                            ),
                            Padding(padding: EdgeInsets.all(10)),

                            Row(
                              children: [
                                Expanded(
                                  child: input(
                                    context,
                                    ratioMeriendaController,
                                    0.1,
                                    10,
                                    'Ratio Merienda',
                                  ),
                                ),
                              ],
                            ),
                            Padding(padding: EdgeInsets.all(10)),

                            Row(
                              children: [
                                Expanded(
                                  child: input(
                                    context,
                                    ratioCenaController,
                                    0.1,
                                    10,
                                    'Ratio Cena',
                                  ),
                                ),
                              ],
                            ),
                            Padding(padding: EdgeInsets.all(10)),

                            Row(
                              children: [
                                Expanded(
                                  child: input(
                                    context,
                                    factorSensibilidadController,
                                    1,
                                    300,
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
                                    context,
                                    glucosaObjetivoController,
                                    1,
                                    200,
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
                                    context,
                                    glucosaDeporteController,
                                    1,
                                    200,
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
                                    context,
                                    hidratosRacionController,
                                    1,
                                    100,
                                    'Hidratos - Ración',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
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
    );
  }
}
