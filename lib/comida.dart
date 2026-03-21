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

        gr100 = double.tryParse(
          gramos100_01.text.toString().replaceAll(',', '.'),
        );
        gr = double.tryParse(gramos_01.text.toString().replaceAll(',', '.'));
        raciones_01.text = ((gr100 ?? 0) * (gr ?? 0) / hr).toStringAsFixed(1);
        ra += (gr100 ?? 0) * (gr ?? 0) / hr;

        gr100 = double.tryParse(
          gramos100_02.text.toString().replaceAll(',', '.'),
        );
        gr = double.tryParse(gramos_02.text.toString().replaceAll(',', '.'));
        raciones_02.text = ((gr100 ?? 0) * (gr ?? 0) / hr).toStringAsFixed(1);
        ra += (gr100 ?? 0) * (gr ?? 0) / hr;

        gr100 = double.tryParse(
          gramos100_03.text.toString().replaceAll(',', '.'),
        );
        gr = double.tryParse(gramos_03.text.toString().replaceAll(',', '.'));
        ra += (gr100 ?? 0) * (gr ?? 0) / hr;
        raciones_03.text = ((gr100 ?? 0) * (gr ?? 0) / hr).toStringAsFixed(1);

        gr100 = double.tryParse(
          gramos100_04.text.toString().replaceAll(',', '.'),
        );
        gr = double.tryParse(gramos_04.text.toString().replaceAll(',', '.'));
        raciones_04.text = ((gr100 ?? 0) * (gr ?? 0) / hr).toStringAsFixed(1);
        ra += (gr100 ?? 0) * (gr ?? 0) / hr;

        gr100 = double.tryParse(
          gramos100_05.text.toString().replaceAll(',', '.'),
        );
        gr = double.tryParse(gramos_05.text.toString().replaceAll(',', '.'));
        ra += (gr100 ?? 0) * (gr ?? 0) / hr;
        raciones_05.text = ((gr100 ?? 0) * (gr ?? 0) / hr).toStringAsFixed(1);

        gr100 = double.tryParse(
          gramos100_06.text.toString().replaceAll(',', '.'),
        );
        gr = double.tryParse(gramos_06.text.toString().replaceAll(',', '.'));
        raciones_06.text = ((gr100 ?? 0) * (gr ?? 0) / hr).toStringAsFixed(1);
        ra += (gr100 ?? 0) * (gr ?? 0) / hr;

        racionesTotales.text = ra.toStringAsFixed(1);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Row(
          children: [
            Icon(Icons.dining_sharp, size: 40),
            SizedBox(width: 10),
            Text(widget.title),
          ],
        ),
      ),
      body: Container(
        color: const Color.fromARGB(255, 42, 42, 42),
        padding: EdgeInsets.only(left: 10, right: 10),
        alignment: AlignmentGeometry.topCenter,
        child: Container(
          color: const Color.fromARGB(255, 224, 224, 224),
          padding: EdgeInsets.all(10),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 800),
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
                      Expanded(child: input(gramos100_01, 'GrHCx100Gr')),
                      Expanded(child: input(gramos_01, 'GrPesado')),
                      Expanded(child: input(raciones_01, 'RHC')),
                    ],
                  ),
                  Padding(padding: EdgeInsets.all(5)),
                  Row(
                    children: [
                      Expanded(child: input(gramos100_02, 'GrHCx100Gr')),
                      Expanded(child: input(gramos_02, 'GrPesado')),
                      Expanded(child: input(raciones_02, 'RHC')),
                    ],
                  ),
                  Padding(padding: EdgeInsets.all(5)),
                  Row(
                    children: [
                      Expanded(child: input(gramos100_03, 'GrHCx100Gr')),
                      Expanded(child: input(gramos_03, 'GrPesado')),
                      Expanded(child: input(raciones_03, 'RHC')),
                    ],
                  ),
                  Padding(padding: EdgeInsets.all(5)),
                  Row(
                    children: [
                      Expanded(child: input(gramos100_04, 'GrHCx100Gr')),
                      Expanded(child: input(gramos_04, 'GrPesado')),
                      Expanded(child: input(raciones_04, 'RHC')),
                    ],
                  ),
                  Padding(padding: EdgeInsets.all(5)),
                  Row(
                    children: [
                      Expanded(child: input(gramos100_05, 'GrHCx100Gr')),
                      Expanded(child: input(gramos_05, 'GrPesado')),
                      Expanded(child: input(raciones_05, 'RHC')),
                    ],
                  ),
                  Padding(padding: EdgeInsets.all(5)),
                  Row(
                    children: [
                      Expanded(child: input(gramos100_06, 'GrHCx100Gr')),
                      Expanded(child: input(gramos_06, 'GrPesado')),
                      Expanded(child: input(raciones_06, 'RHC')),
                    ],
                  ),
                  Divider(),
                  Row(
                    children: [
                      Expanded(child: input(racionesTotales, 'Raciones HC')),
                    ],
                  ),
                ],
              ),
            ),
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
            heroTag: 2,
            onPressed: () {
              Navigator.pop(context, racionesTotales.text);
            },
            child: Icon(Icons.send),
          ),
        ],
      ),
    );
  }
}
