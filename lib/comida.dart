import 'package:flutter/material.dart';
import 'package:glucosayraciones/shared.dart';

class Comida extends StatefulWidget {
  const Comida({super.key, required this.title});

  final String title;

  @override
  State<Comida> createState() => _ComidaState();
}

class _ComidaState extends State<Comida> {
  TextEditingController gramos100_01 = TextEditingController();
  TextEditingController gramos100_02 = TextEditingController();
  TextEditingController gramos100_03 = TextEditingController();
  TextEditingController gramos100_04 = TextEditingController();
  TextEditingController gramos100_05 = TextEditingController();
  TextEditingController gramos100_06 = TextEditingController();
  TextEditingController gramos_01 = TextEditingController();
  TextEditingController gramos_02 = TextEditingController();
  TextEditingController gramos_03 = TextEditingController();
  TextEditingController gramos_04 = TextEditingController();
  TextEditingController gramos_05 = TextEditingController();
  TextEditingController gramos_06 = TextEditingController();
  TextEditingController raciones_01 = TextEditingController();
  TextEditingController raciones_02 = TextEditingController();
  TextEditingController raciones_03 = TextEditingController();
  TextEditingController raciones_04 = TextEditingController();
  TextEditingController raciones_05 = TextEditingController();
  TextEditingController raciones_06 = TextEditingController();

  TextEditingController racionesTotales = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  void calcular() {
    leerDato('hidratosRacion').then((d) {
      double? gr100;
      double? gr;
      double ra = 0;
      double hr;

      setState(() {
        hr = double.parse(d!) * 100;
        if (hr <= 0) return;

        gr100 = double.tryParse(gramos100_01.text);
        gr = double.tryParse(gramos_01.text);
        raciones_01.text = ((gr100 ?? 0) * (gr ?? 0) / hr).toStringAsFixed(1);
        ra += (gr100 ?? 0) * (gr ?? 0) / hr;

        gr100 = double.tryParse(gramos100_02.text);
        gr = double.tryParse(gramos_02.text);
        raciones_02.text = ((gr100 ?? 0) * (gr ?? 0) / hr).toStringAsFixed(1);
        ra += (gr100 ?? 0) * (gr ?? 0) / hr;

        gr100 = double.tryParse(gramos100_03.text);
        gr = double.tryParse(gramos_03.text);
        ra += (gr100 ?? 0) * (gr ?? 0) / hr;
        raciones_03.text = ((gr100 ?? 0) * (gr ?? 0) / hr).toStringAsFixed(1);

        gr100 = double.tryParse(gramos100_04.text);
        gr = double.tryParse(gramos_04.text);
        raciones_04.text = ((gr100 ?? 0) * (gr ?? 0) / hr).toStringAsFixed(1);
        ra += (gr100 ?? 0) * (gr ?? 0) / hr;

        gr100 = double.tryParse(gramos100_05.text);
        gr = double.tryParse(gramos_05.text);
        ra += (gr100 ?? 0) * (gr ?? 0) / hr;
        raciones_05.text = ((gr100 ?? 0) * (gr ?? 0) / hr).toStringAsFixed(1);

        gr100 = double.tryParse(gramos100_06.text);
        gr = double.tryParse(gramos_06.text);
        raciones_06.text = ((gr100 ?? 0) * (gr ?? 0) / hr).toStringAsFixed(1);
        ra += (gr100 ?? 0) * (gr ?? 0) / hr;

        racionesTotales.text = ra.toStringAsFixed(1);
      });
    });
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
                Row(
                  children: [
                    Icon(Icons.dining_sharp),
                    Padding(padding: EdgeInsets.all(10)),
                    Text(
                      'Comida',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),

                Divider(),
                Row(
                  children: [
                    Expanded(child: input(gramos100_01, 'Grx100')),
                    Expanded(child: input(gramos_01, 'Gramos')),
                    Expanded(child: input(raciones_01, 'Raciones')),
                  ],
                ),
                Padding(padding: EdgeInsets.all(5)),
                Row(
                  children: [
                    Expanded(child: input(gramos100_02, 'Grx100')),
                    Expanded(child: input(gramos_02, 'Gramos')),
                    Expanded(child: input(raciones_02, 'Raciones')),
                  ],
                ),
                Padding(padding: EdgeInsets.all(5)),
                Row(
                  children: [
                    Expanded(child: input(gramos100_03, 'Grx100')),
                    Expanded(child: input(gramos_03, 'Gramos')),
                    Expanded(child: input(raciones_03, 'Raciones')),
                  ],
                ),
                Padding(padding: EdgeInsets.all(5)),
                Row(
                  children: [
                    Expanded(child: input(gramos100_04, 'Grx100')),
                    Expanded(child: input(gramos_04, 'Gramos')),
                    Expanded(child: input(raciones_04, 'Raciones')),
                  ],
                ),
                Padding(padding: EdgeInsets.all(5)),
                Row(
                  children: [
                    Expanded(child: input(gramos100_05, 'Grx100')),
                    Expanded(child: input(gramos_05, 'Gramos')),
                    Expanded(child: input(raciones_05, 'Raciones')),
                  ],
                ),
                Padding(padding: EdgeInsets.all(5)),
                Row(
                  children: [
                    Expanded(child: input(gramos100_06, 'Grx100')),
                    Expanded(child: input(gramos_06, 'Gramos')),
                    Expanded(child: input(raciones_06, 'Raciones')),
                  ],
                ),
                Divider(),
                Row(
                  children: [
                    Expanded(child: input(racionesTotales, 'Raciones Totales')),
                  ],
                ),
              ],
            ),
          ),
        ),

        floatingActionButton: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            FloatingActionButton(
              heroTag: 1,
              onPressed: () {
                calcular();
              },
              child: Icon(Icons.calculate),
            ),
            Padding(padding: EdgeInsets.all(10)),
            FloatingActionButton(
              heroTag: 1,
              onPressed: () {
                Navigator.pop(context, racionesTotales.text);
              },
              child: Icon(Icons.send),
            ),
          ],
        ),
      ),
    );
  }
}
