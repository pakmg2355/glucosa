import 'dart:math';
import 'package:flutter/material.dart';
import 'package:glucosayraciones/alimentos.dart';
import 'package:glucosayraciones/historico.dart';
import 'package:glucosayraciones/ratios.dart';
import 'package:glucosayraciones/shared.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

enum MenuOption {
  alimentos,
  borrar,
  editarRatios,
  guardar,
  cargar,
  historico,
  recalcular,
}

class _MyHomePageState extends State<MyHomePage> {
  late bool deporte;
  int ratioEfectivo = 1;

  TextEditingController ratioDesayunoController = TextEditingController();
  TextEditingController ratioAlmuerzoController = TextEditingController();
  TextEditingController ratioComidaController = TextEditingController();
  TextEditingController ratioMeriendaController = TextEditingController();
  TextEditingController ratioCenaController = TextEditingController();
  TextEditingController factorSensibilidadController = TextEditingController();

  TextEditingController hidratosXRacion = TextEditingController();

  TextEditingController glucosaController = TextEditingController();
  TextEditingController glucosaObjetivoController = TextEditingController();
  TextEditingController glucosaDeporteController = TextEditingController();

  TextEditingController grPesadosTotal = TextEditingController();
  TextEditingController racionesTotal = TextEditingController();

  TextEditingController grPesados_1 = TextEditingController();
  TextEditingController grX100_1 = TextEditingController();
  TextEditingController raciones_1 = TextEditingController();

  TextEditingController grPesados_2 = TextEditingController();
  TextEditingController grX100_2 = TextEditingController();
  TextEditingController raciones_2 = TextEditingController();

  TextEditingController grPesados_3 = TextEditingController();
  TextEditingController grX100_3 = TextEditingController();
  TextEditingController raciones_3 = TextEditingController();

  TextEditingController grPesados_4 = TextEditingController();
  TextEditingController grX100_4 = TextEditingController();
  TextEditingController raciones_4 = TextEditingController();

  TextEditingController grPesados_5 = TextEditingController();
  TextEditingController grX100_5 = TextEditingController();
  TextEditingController raciones_5 = TextEditingController();

  TextEditingController comentarios = TextEditingController();

  String insulina = '0';
  String totoroRandom = '1';

  String generaRandom() {
    final random = Random();
    int numero = random.nextInt(9) + 1;
    return numero.toString();
  }

  void leerDatosGuardados() {
    leerDato('ratioDesayuno').then((d) {
      setState(() => ratioDesayunoController.text = d!);
    });
    leerDato('ratioAlmuerzo').then((d) {
      setState(() => ratioAlmuerzoController.text = d!);
    });
    leerDato('ratioComida').then((d) {
      setState(() => ratioComidaController.text = d!);
    });
    leerDato('ratioMerienda').then((d) {
      setState(() => ratioMeriendaController.text = d!);
    });
    leerDato('ratioCena').then((d) {
      setState(() => ratioCenaController.text = d!);
    });
    leerDato('factorSensibilidad').then((d) {
      setState(() => factorSensibilidadController.text = d!);
    });
    leerDato('glucosaObjetivo').then((d) {
      setState(() {
        glucosaObjetivoController.text = d!;
        glucosaController.text = d;
      });
    });
    leerDato('glucosaDeporte').then((d) {
      setState(() => glucosaDeporteController.text = d!);
    });
    leerDato('hidratosRacion').then((d) {
      setState(() => hidratosXRacion.text = d!);
    });

    setState(() {
      insulina = calcularInsulina();
    });
  }

  void borrarCampos() {
    final list = [
      grX100_1,
      grPesados_1,
      raciones_1,
      grX100_2,
      grPesados_2,
      raciones_2,
      grX100_3,
      grPesados_3,
      raciones_3,
      grX100_4,
      grPesados_4,
      raciones_4,
      grX100_5,
      grPesados_5,
      raciones_5,
    ];

    for (var c in list) {
      c.text = '0';
    }
    comentarios.text = '';

    grPesadosTotal.text = '0';
    racionesTotal.text = '0';
  }

  @override
  void initState() {
    super.initState();
    leerDatosGuardados();

    deporte = false;
    ratioEfectivo = getRatioByTime();

    glucosaController.text = glucosaObjetivoController.text;

    borrarCampos();
  }

  String calcularInsulina() {
    try {
      final raciones = safeValue(racionesTotal);
      final glucosa = safeValue(glucosaController);
      final factor = safeValue(factorSensibilidadController);
      final objetivo = safeValue(glucosaObjetivoController);

      final ratios = [
        safeValue(ratioDesayunoController),
        safeValue(ratioAlmuerzoController),
        safeValue(ratioComidaController),
        safeValue(ratioMeriendaController),
        safeValue(ratioCenaController),
      ];

      if (glucosa <= 0 || objetivo <= 0) return '0';

      final ratioSeleccionado =
          (ratioEfectivo >= 1 && ratioEfectivo <= ratios.length)
          ? ratios[ratioEfectivo - 1]
          : 0;

      if (ratioSeleccionado <= 0) return '0';

      final insulinaRaciones = raciones * ratioSeleccionado;
      double correccion = factor > 0 ? (glucosa - objetivo) / factor : 0;

      double total = insulinaRaciones + correccion;

      if (total.isNaN || total.isInfinite) return '0';

      final totalRedondeado = roundHalf(total);

      setState(() {
        totoroRandom = generaRandom();
      });

      return totalRedondeado <= 0 ? '0' : totalRedondeado.toStringAsFixed(1);
    } catch (_) {
      return '0';
    }
  }

  void guardarValores() {
    guardarDato('f1.1', grX100_1.text);
    guardarDato('f1.2', grPesados_1.text);
    guardarDato('f1.3', raciones_1.text);
    guardarDato('f2.1', grX100_2.text);
    guardarDato('f2.2', grPesados_2.text);
    guardarDato('f2.3', raciones_2.text);
    guardarDato('f3.1', grX100_3.text);
    guardarDato('f3.2', grPesados_3.text);
    guardarDato('f3.3', raciones_3.text);
    guardarDato('f4.1', grX100_4.text);
    guardarDato('f4.2', grPesados_4.text);
    guardarDato('f4.3', raciones_4.text);
    guardarDato('f5.1', grX100_5.text);
    guardarDato('f5.2', grPesados_5.text);
    guardarDato('f5.3', raciones_5.text);
    guardarDato('t1', grPesadosTotal.text);
    guardarDato('t2', racionesTotal.text);
    guardarDato('t3', comentarios.text);
    guardarDato('t4', insulina);

    guardarHistorico([
      grX100_1.text,
      grPesados_1.text,
      raciones_1.text,
      grX100_2.text,
      grPesados_2.text,
      raciones_2.text,
      grX100_3.text,
      grPesados_3.text,
      raciones_3.text,
      grX100_4.text,
      grPesados_4.text,
      raciones_4.text,
      grX100_5.text,
      grPesados_5.text,
      raciones_5.text,
      grPesadosTotal.text,
      racionesTotal.text,
      comentarios.text,
      insulina,
    ]);
  }

  Future<void> cargarDatos() async {
    final d11 = await leerDato('f1.1');
    final d12 = await leerDato('f1.2');
    final d13 = await leerDato('f1.3');

    final d21 = await leerDato('f2.1');
    final d22 = await leerDato('f2.2');
    final d23 = await leerDato('f2.3');

    final d31 = await leerDato('f3.1');
    final d32 = await leerDato('f3.2');
    final d33 = await leerDato('f3.3');

    final d41 = await leerDato('f4.1');
    final d42 = await leerDato('f4.2');
    final d43 = await leerDato('f4.3');

    final d51 = await leerDato('f5.1');
    final d52 = await leerDato('f5.2');
    final d53 = await leerDato('f5.3');

    final t1 = await leerDato('t1');
    final t2 = await leerDato('t2');
    final t3 = await leerDato('t3');

    setState(() {
      grX100_1.text = d11 ?? '';
      grPesados_1.text = d12 ?? '';
      raciones_1.text = d13 ?? '';

      grX100_2.text = d21 ?? '';
      grPesados_2.text = d22 ?? '';
      raciones_2.text = d23 ?? '';

      grX100_3.text = d31 ?? '';
      grPesados_3.text = d32 ?? '';
      raciones_3.text = d33 ?? '';

      grX100_4.text = d41 ?? '';
      grPesados_4.text = d42 ?? '';
      raciones_4.text = d43 ?? '';

      grX100_5.text = d51 ?? '';
      grPesados_5.text = d52 ?? '';
      raciones_5.text = d53 ?? '';

      grPesadosTotal.text = t1 ?? '';
      racionesTotal.text = t2 ?? '';

      comentarios.text = t3 ?? '';

      insulina = calcularInsulina();
    });
  }

  void manejarMenu(MenuOption option) {
    switch (option) {
      case MenuOption.alimentos:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const BuscadorAlimentos()),
        );
        break;

      case MenuOption.borrar:
        borrarCampos();
        setState(() {
          insulina = calcularInsulina();
        });
        break;

      case MenuOption.editarRatios:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const Ratios(title: 'Edición de Ratios'),
          ),
        ).then((_) => leerDatosGuardados());
        break;

      case MenuOption.recalcular:
        setState(() {
          insulina = calcularInsulina();
        });
        break;

      case MenuOption.guardar:
        guardarValores();
        break;

      case MenuOption.cargar:
        cargarDatos();
        break;

      case MenuOption.historico:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const HistoricoPage()),
        );
        break;
    }
  }

  Widget ratioButton(String label1, String label2, int value) {
    final selected = ratioEfectivo == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          ratioEfectivo = value;
          insulina = calcularInsulina();
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.green : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label1,
              style: TextStyle(
                fontSize: 12,
                color: selected ? Colors.white : Colors.black87,
              ),
            ),
            SizedBox(height: 2), // pequeño espacio

            Container(
              height: 1,
              width: 30, // controla lo larga que es la línea
              color: selected ? Colors.white70 : Colors.black26,
            ),

            SizedBox(height: 2), // pequeño espacio
            Text(
              label2,
              style: TextStyle(
                fontSize: 12,
                color: selected ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String calcularRaciones(String x100_, String gr_) {
    if (x100_ != '0' && gr_ != '0') {
      double hcxracion = double.parse(hidratosXRacion.text);
      double gr100 = double.parse(x100_);
      double gr = double.parse(gr_);
      double raciones = (gr100 * gr / 100) / hcxracion;
      return raciones.toStringAsFixed(1);
    }
    return '0';
  }

  void calcularTotales() {
    grPesadosTotal.text =
        (double.parse(grPesados_1.text) +
                double.parse(grPesados_2.text) +
                double.parse(grPesados_3.text) +
                double.parse(grPesados_4.text) +
                double.parse(grPesados_5.text))
            .toStringAsFixed(1);

    racionesTotal.text =
        (double.parse(raciones_1.text) +
                double.parse(raciones_2.text) +
                double.parse(raciones_3.text) +
                double.parse(raciones_4.text) +
                double.parse(raciones_5.text))
            .toStringAsFixed(1);

    setState(() {
      insulina = calcularInsulina();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Row(
          children: [
            Icon(Icons.calculate, size: 40),
            SizedBox(width: 10),
            Text(widget.title),
          ],
        ),
        actions: [
          PopupMenuButton<MenuOption>(
            icon: Icon(Icons.menu),
            onSelected: manejarMenu,
            itemBuilder: (context) => [
              PopupMenuItem(
                value: MenuOption.borrar,
                child: ListTile(
                  leading: Icon(Icons.delete, color: Colors.red),
                  title: Text('Borrar campos'),
                ),
              ),

              PopupMenuItem(
                value: MenuOption.editarRatios,
                child: ListTile(
                  leading: Icon(Icons.edit, color: Colors.blue),
                  title: Text('Editar ratios'),
                ),
              ),
              PopupMenuItem(
                value: MenuOption.guardar,
                child: ListTile(
                  leading: Icon(Icons.save, color: Colors.green),
                  title: Text('Guardar'),
                ),
              ),
              PopupMenuItem(
                value: MenuOption.cargar,
                child: ListTile(
                  leading: Icon(Icons.download, color: Colors.orange),
                  title: Text('Cargar'),
                ),
              ),
              PopupMenuItem(
                value: MenuOption.historico,
                child: ListTile(
                  leading: Icon(Icons.history, color: Colors.purple),
                  title: Text('Histórico'),
                ),
              ),
              PopupMenuItem(
                value: MenuOption.recalcular,
                child: ListTile(
                  leading: Icon(Icons.refresh, color: Colors.blueAccent),
                  title: Text('Recalcular'),
                ),
              ),
              PopupMenuItem(
                value: MenuOption.alimentos,
                child: ListTile(
                  leading: Icon(Icons.apple, color: Colors.blueGrey),
                  title: Text('Buscar alimentos'),
                ),
              ),
            ],
          ),
        ],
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
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: input(
                                    context,
                                    grX100_1,
                                    0.2,
                                    100,
                                    'HC 100gr',
                                    onChanged: () {
                                      setState(() {
                                        raciones_1.text = calcularRaciones(
                                          grX100_1.text,
                                          grPesados_1.text,
                                        );
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: input(
                                    context,
                                    grPesados_1,
                                    1,
                                    500,
                                    'Gramos',
                                    onChanged: () {
                                      setState(() {
                                        raciones_1.text = calcularRaciones(
                                          grX100_1.text,
                                          grPesados_1.text,
                                        );
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: input(
                                    context,
                                    raciones_1,
                                    0.1,
                                    10,
                                    'Raciones',
                                    onChanged: () {
                                      setState(() {
                                        grX100_1.text = '0';
                                        grPesados_1.text = '0';
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                            Row(
                              children: [
                                Expanded(
                                  child: input(
                                    context,
                                    grX100_2,
                                    0.2,
                                    100,
                                    'HC 100gr',
                                    onChanged: () {
                                      setState(() {
                                        raciones_2.text = calcularRaciones(
                                          grX100_2.text,
                                          grPesados_2.text,
                                        );
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: input(
                                    context,
                                    grPesados_2,
                                    1,
                                    500,
                                    'Gramos',
                                    onChanged: () {
                                      setState(() {
                                        raciones_2.text = calcularRaciones(
                                          grX100_2.text,
                                          grPesados_2.text,
                                        );
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: input(
                                    context,
                                    raciones_2,
                                    0.1,
                                    10,
                                    'Raciones',
                                    onChanged: () {
                                      setState(() {
                                        grX100_2.text = '0';
                                        grPesados_2.text = '0';
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                            Row(
                              children: [
                                Expanded(
                                  child: input(
                                    context,
                                    grX100_3,
                                    0.2,
                                    100,
                                    'HC 100gr',
                                    onChanged: () {
                                      setState(() {
                                        raciones_3.text = calcularRaciones(
                                          grX100_3.text,
                                          grPesados_3.text,
                                        );
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: input(
                                    context,
                                    grPesados_3,
                                    1,
                                    500,
                                    'Gramos',
                                    onChanged: () {
                                      setState(() {
                                        raciones_3.text = calcularRaciones(
                                          grX100_3.text,
                                          grPesados_3.text,
                                        );
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: input(
                                    context,
                                    raciones_3,
                                    0.1,
                                    10,
                                    'Raciones',
                                    onChanged: () {
                                      setState(() {
                                        grX100_3.text = '0';
                                        grPesados_3.text = '0';
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                            Row(
                              children: [
                                Expanded(
                                  child: input(
                                    context,
                                    grX100_4,
                                    0.2,
                                    100,
                                    'HC 100gr',
                                    onChanged: () {
                                      setState(() {
                                        raciones_4.text = calcularRaciones(
                                          grX100_4.text,
                                          grPesados_4.text,
                                        );
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: input(
                                    context,
                                    grPesados_4,
                                    1,
                                    500,
                                    'Gramos',
                                    onChanged: () {
                                      setState(() {
                                        raciones_4.text = calcularRaciones(
                                          grX100_4.text,
                                          grPesados_4.text,
                                        );
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: input(
                                    context,
                                    raciones_4,
                                    0.1,
                                    10,
                                    'Raciones',
                                    onChanged: () {
                                      setState(() {
                                        grX100_4.text = '0';
                                        grPesados_4.text = '0';
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                            Row(
                              children: [
                                Expanded(
                                  child: input(
                                    context,
                                    grX100_5,
                                    0.2,
                                    100,
                                    'HC 100gr',
                                    onChanged: () {
                                      setState(() {
                                        raciones_5.text = calcularRaciones(
                                          grX100_5.text,
                                          grPesados_5.text,
                                        );
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: input(
                                    context,
                                    grPesados_5,
                                    1,
                                    500,
                                    'Gramos',
                                    onChanged: () {
                                      setState(() {
                                        raciones_5.text = calcularRaciones(
                                          grX100_5.text,
                                          grPesados_5.text,
                                        );
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: input(
                                    context,
                                    raciones_5,
                                    0.1,
                                    10,
                                    'Raciones',
                                    onChanged: () {
                                      setState(() {
                                        grX100_5.text = '0';
                                        grPesados_5.text = '0';
                                        calcularTotales();
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                            Row(
                              children: [
                                Expanded(
                                  child: input(
                                    context,
                                    grPesadosTotal,

                                    1,
                                    500,
                                    'Total Pesado',
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: input(
                                    context,
                                    racionesTotal,
                                    0.1,
                                    50,
                                    'Total Raciones',
                                    onChanged: () {
                                      setState(() {
                                        insulina = calcularInsulina();
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: input(
                                    context,
                                    glucosaController,
                                    1,
                                    500,
                                    'Glucosa',
                                    onChanged: () {
                                      setState(() {
                                        insulina = calcularInsulina();
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: input(
                                    context,
                                    glucosaObjetivoController,
                                    1,
                                    200,
                                    'Glucosa Objetivo',
                                    onChanged: () {
                                      setState(() {
                                        insulina = calcularInsulina();
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ratioButton(
                                  'De',
                                  getValue(
                                    ratioDesayunoController,
                                  ).toStringAsFixed(1),
                                  1,
                                ),
                                ratioButton(
                                  'Al',
                                  getValue(
                                    ratioAlmuerzoController,
                                  ).toStringAsFixed(1),
                                  2,
                                ),
                                ratioButton(
                                  'Co',
                                  getValue(
                                    ratioComidaController,
                                  ).toStringAsFixed(1),
                                  3,
                                ),
                                ratioButton(
                                  'Me',
                                  getValue(
                                    ratioMeriendaController,
                                  ).toStringAsFixed(1),
                                  4,
                                ),
                                ratioButton(
                                  'Ce',
                                  getValue(
                                    ratioCenaController,
                                  ).toStringAsFixed(1),
                                  5,
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: inputText(
                                    context,
                                    comentarios,
                                    'Comentarios',
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 2,
                                horizontal: 16,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Theme.of(context).colorScheme.primary
                                        .withValues(alpha: 0.15),
                                    Theme.of(context).colorScheme.primary
                                        .withValues(alpha: 0.05),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Theme.of(context).colorScheme.primary
                                        .withValues(alpha: 0.2),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                                border: Border.all(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primary.withValues(alpha: 0.15),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: 60,
                                    height: 60,
                                    child: Image.asset(
                                      'assets/totoro$totoroRandom.png',
                                    ),
                                  ),
                                  Text(
                                    insulina.toString(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayLarge
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.primary,
                                          letterSpacing: 1.2,
                                        ),
                                  ),

                                  InkWell(
                                    onTap: () {
                                      setState(() {
                                        deporte = !deporte;
                                        if (deporte) {
                                          double obj = getValue(
                                            glucosaObjetivoController,
                                          );
                                          double objde = getValue(
                                            glucosaDeporteController,
                                          );
                                          glucosaObjetivoController.text =
                                              (obj + objde).toString();

                                          insulina = calcularInsulina();
                                        } else {
                                          leerDato('glucosaObjetivo').then((d) {
                                            setState(() {
                                              glucosaObjetivoController.text =
                                                  d!;
                                              insulina = calcularInsulina();
                                            });
                                          });
                                        }
                                      });
                                    },
                                    child: Icon(
                                      Icons.run_circle,
                                      color: deporte
                                          ? Colors.green
                                          : Colors.grey,
                                      size: 50,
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
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
