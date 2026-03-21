import 'package:flutter/material.dart';
import 'package:glucosayraciones/alimentos.dart';
import 'package:glucosayraciones/comida.dart';
import 'package:glucosayraciones/ratios.dart';
import 'package:glucosayraciones/shared.dart';

const ANCHO = 400;

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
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

  TextEditingController hidratosController = TextEditingController();
  TextEditingController racionesController = TextEditingController();
  TextEditingController glucosaController = TextEditingController();
  TextEditingController glucosaObjetivoController = TextEditingController();
  TextEditingController glucosaDeporteController = TextEditingController();
  TextEditingController gramosTotales = TextEditingController();
  TextEditingController gramosCada100 = TextEditingController();
  TextEditingController hidratosRacionController = TextEditingController();
  String insulina = '0';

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
          glucosaController.text = d;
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

  void borrarCampos() {
    gramosCada100.text = '0';
    gramosTotales.text = '0';
    hidratosController.text = '0';
    racionesController.text = '0';
  }

  @override
  void initState() {
    super.initState();

    leerDatosGuardados();

    deporte = false;

    ratioEfectivo = getRatioByTime();

    hidratosController.text = '0';
    racionesController.text = '0';
    glucosaController.text = glucosaObjetivoController.text;
    gramosCada100.text = '0';
    gramosTotales.text = '0';
  }

  String calcularInsulina_old() {
    try {
      double raciones = getValue(racionesController);
      double glucosa = getValue(glucosaController);
      double ratiode = getValue(ratioDesayunoController);
      double ratioal = getValue(ratioAlmuerzoController);
      double ratioco = getValue(ratioComidaController);
      double ratiome = getValue(ratioMeriendaController);
      double ratioce = getValue(ratioCenaController);
      double factor = getValue(factorSensibilidadController);
      double glucosaObjetivo = getValue(glucosaObjetivoController);

      double udFactor = 0;

      if (glucosa <= 0) return '0';

      if (factor > 0) udFactor = (glucosa - glucosaObjetivo) / factor;

      if (ratioEfectivo == 1) {
        raciones = raciones * ratiode;
      } else if (ratioEfectivo == 2) {
        raciones = raciones * ratioal;
      } else if (ratioEfectivo == 3) {
        raciones = raciones * ratioco;
      } else if (ratioEfectivo == 4) {
        raciones = raciones * ratiome;
      } else if (ratioEfectivo == 5) {
        raciones = raciones * ratioce;
      }

      double total = raciones + udFactor;
      double totalRedondeado = roundHalf(total);

      if (totalRedondeado < 0) return '0';

      return totalRedondeado.toStringAsFixed(1);
    } catch (error) {
      return '0';
    }
  }

  String calcularInsulina() {
    try {
      final raciones = safeValue(racionesController);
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

      final correccion = factor > 0 ? (glucosa - objetivo) / factor : 0;

      double total = insulinaRaciones + correccion;

      if (total.isNaN || total.isInfinite) return '0';

      final totalRedondeado = roundHalf(total);

      return totalRedondeado <= 0 ? '0' : totalRedondeado.toStringAsFixed(1);
    } catch (_) {
      return '0';
    }
  }

  Widget ratioButton(String label, int value) {
    final selected = ratioEfectivo == value;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              ratioEfectivo = value;
              insulina = calcularInsulina();
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: selected ? Colors.green : Colors.grey.shade300,
            foregroundColor: selected ? Colors.white : Colors.black87,
            elevation: selected ? 4 : 0,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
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
                  if (MediaQuery.of(context).size.width > 600)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RatioCard(
                          label: 'DE',
                          value: getValue(
                            ratioDesayunoController,
                          ).toStringAsFixed(1),
                        ),
                        RatioCard(
                          label: 'AL',
                          value: getValue(
                            ratioAlmuerzoController,
                          ).toStringAsFixed(1),
                        ),
                        RatioCard(
                          label: 'CO',
                          value: getValue(
                            ratioComidaController,
                          ).toStringAsFixed(1),
                        ),
                        RatioCard(
                          label: 'ME',
                          value: getValue(
                            ratioMeriendaController,
                          ).toStringAsFixed(1),
                        ),
                        RatioCard(
                          label: 'CE',
                          value: getValue(
                            ratioCenaController,
                          ).toStringAsFixed(1),
                        ),
                      ],
                    ),
                  Padding(padding: EdgeInsets.all(10)),
                  if (MediaQuery.of(context).size.width <= ANCHO)
                    Row(
                      children: [
                        Expanded(
                          child: input(
                            gramosCada100,
                            'Gramos HC cada 100',
                            onChanged: () {
                              setState(() {
                                double gramos100 = getValue(gramosCada100);
                                double gramostotal = getValue(gramosTotales);
                                double hidratosracion = getValue(
                                  hidratosRacionController,
                                );

                                if (gramostotal > 0 &&
                                    gramos100 > 0 &&
                                    hidratosracion > 0) {
                                  double r = gramostotal * gramos100 / 100;
                                  hidratosController.text = r.toStringAsFixed(
                                    1,
                                  );
                                  r = r / hidratosracion;
                                  racionesController.text = r.toStringAsFixed(
                                    1,
                                  );
                                  insulina = calcularInsulina();
                                }
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: input(
                            gramosTotales,
                            'Gramos Pesados',
                            onChanged: () {
                              setState(() {
                                double gramos100 = getValue(gramosCada100);
                                double gramostotal = getValue(gramosTotales);
                                double hidratosracion = getValue(
                                  hidratosRacionController,
                                );

                                if (gramostotal > 0 &&
                                    gramos100 > 0 &&
                                    hidratosracion > 0) {
                                  double r = gramostotal * gramos100 / 100;
                                  hidratosController.text = r.toStringAsFixed(
                                    1,
                                  );
                                  r = r / hidratosracion;
                                  racionesController.text = r.toStringAsFixed(
                                    1,
                                  );
                                  insulina = calcularInsulina();
                                }
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  if (MediaQuery.of(context).size.width > ANCHO)
                    Row(
                      children: [
                        Expanded(
                          child: input(
                            gramosCada100,
                            'Gramos HC cada 100',
                            onChanged: () {
                              setState(() {
                                double gramos100 = getValue(gramosCada100);
                                double gramostotal = getValue(gramosTotales);
                                double hidratosracion = getValue(
                                  hidratosRacionController,
                                );

                                if (gramostotal > 0 &&
                                    gramos100 > 0 &&
                                    hidratosracion > 0) {
                                  double r = gramostotal * gramos100 / 100;
                                  hidratosController.text = r.toStringAsFixed(
                                    1,
                                  );
                                  r = r / hidratosracion;
                                  racionesController.text = r.toStringAsFixed(
                                    1,
                                  );
                                  insulina = calcularInsulina();
                                }
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  if (MediaQuery.of(context).size.width > ANCHO)
                    const SizedBox(height: 15),
                  if (MediaQuery.of(context).size.width > ANCHO)
                    Row(
                      children: [
                        const SizedBox(height: 15),
                        Expanded(
                          child: input(
                            gramosTotales,
                            'Gramos Pesados',
                            onChanged: () {
                              setState(() {
                                double gramos100 = getValue(gramosCada100);
                                double gramostotal = getValue(gramosTotales);
                                double hidratosracion = getValue(
                                  hidratosRacionController,
                                );

                                if (gramostotal > 0 &&
                                    gramos100 > 0 &&
                                    hidratosracion > 0) {
                                  double r = gramostotal * gramos100 / 100;
                                  hidratosController.text = r.toStringAsFixed(
                                    1,
                                  );
                                  r = r / hidratosracion;
                                  racionesController.text = r.toStringAsFixed(
                                    1,
                                  );
                                  insulina = calcularInsulina();
                                }
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 15),
                  if (MediaQuery.of(context).size.width <= ANCHO)
                    Row(
                      children: [
                        Expanded(
                          child: input(
                            hidratosController,
                            'Hidratos',
                            onChanged: () {
                              setState(() {
                                gramosCada100.text = '0';
                                gramosTotales.text = '0';

                                double hidratos = getValue(hidratosController);
                                double hidratosracion = getValue(
                                  hidratosRacionController,
                                );

                                if (hidratos > 0) {
                                  double r = hidratos / hidratosracion;
                                  racionesController.text = r.toStringAsFixed(
                                    1,
                                  );
                                  insulina = calcularInsulina();
                                }
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: input(
                            racionesController,
                            'Raciones',
                            onChanged: () {
                              setState(() {
                                gramosCada100.text = '0';
                                gramosTotales.text = '0';
                                hidratosController.text = '0';
                                insulina = calcularInsulina();
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  if (MediaQuery.of(context).size.width > ANCHO)
                    Row(
                      children: [
                        Expanded(
                          child: input(
                            hidratosController,
                            'Hidratos',
                            onChanged: () {
                              setState(() {
                                gramosCada100.text = '0';
                                gramosTotales.text = '0';

                                double hidratos = getValue(hidratosController);
                                double hidratosracion = getValue(
                                  hidratosRacionController,
                                );

                                if (hidratos > 0) {
                                  double r = hidratos / hidratosracion;
                                  racionesController.text = r.toStringAsFixed(
                                    1,
                                  );
                                  insulina = calcularInsulina();
                                }
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  if (MediaQuery.of(context).size.width > ANCHO)
                    const SizedBox(height: 15),

                  if (MediaQuery.of(context).size.width > ANCHO)
                    Row(
                      children: [
                        const SizedBox(height: 15),
                        Expanded(
                          child: input(
                            racionesController,
                            'Raciones',
                            onChanged: () {
                              setState(() {
                                gramosCada100.text = '0';
                                gramosTotales.text = '0';
                                hidratosController.text = '0';
                                insulina = calcularInsulina();
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 15),
                  if (MediaQuery.of(context).size.width <= ANCHO)
                    Row(
                      children: [
                        Expanded(
                          child: input(
                            glucosaController,
                            'Glucosa',
                            onChanged: () {
                              setState(() {
                                insulina = calcularInsulina();
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 15),

                        Expanded(
                          child: input(
                            glucosaObjetivoController,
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
                  if (MediaQuery.of(context).size.width > ANCHO)
                    Row(
                      children: [
                        Expanded(
                          child: input(
                            glucosaController,
                            'Glucosa',
                            onChanged: () {
                              setState(() {
                                insulina = calcularInsulina();
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  if (MediaQuery.of(context).size.width > ANCHO)
                    const SizedBox(height: 15),

                  if (MediaQuery.of(context).size.width > ANCHO)
                    Row(
                      children: [
                        const SizedBox(height: 15),

                        Expanded(
                          child: input(
                            glucosaObjetivoController,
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

                  const SizedBox(height: 15),
                  Row(
                    children: [
                      ratioButton('DE', 1),
                      ratioButton('AL', 2),
                      ratioButton('CO', 3),
                      ratioButton('ME', 4),
                      ratioButton('CE', 5),
                      InkWell(
                        onTap: () {
                          setState(() {
                            deporte = !deporte;
                            if (deporte) {
                              double obj = getValue(glucosaObjetivoController);
                              double objde = getValue(glucosaDeporteController);
                              glucosaObjetivoController.text = (obj + objde)
                                  .toString();

                              insulina = calcularInsulina();
                            } else {
                              leerDato('glucosaObjetivo').then((d) {
                                setState(() {
                                  glucosaObjetivoController.text = d!;
                                  insulina = calcularInsulina();
                                });
                              });
                            }
                          });
                        },
                        child: Icon(
                          Icons.run_circle,
                          color: deporte ? Colors.green : Colors.grey,
                          size: 50,
                        ),
                      ),
                    ],
                  ),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: 6,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.15),
                          Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.05),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.2),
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 80,
                          child: Image.asset('assets/totoro.png'),
                        ),
                        Column(
                          children: [
                            Text('Insulina'),
                            Text(
                              insulina.toString(),
                              style: Theme.of(context).textTheme.displayLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                    letterSpacing: 1.2,
                                  ),
                            ),
                          ],
                        ),

                        SizedBox(
                          width: 80,
                          child: Image.asset('assets/pelusa.png'),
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
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 1,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute<String>(
                  builder: (context) => const BuscadorAlimentos(),
                ),
              );
            },
            child: Icon(Icons.apple),
          ),
          const Padding(padding: EdgeInsets.all(10)),
          FloatingActionButton(
            heroTag: 2,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute<String>(
                  builder: (context) => const Comida(title: 'Registro comida'),
                ),
              ).then((res) {
                if (res == null) return;
                if (res.isNotEmpty) {
                  setState(() {
                    hidratosController.text = '0';
                    gramosCada100.text = '0';
                    gramosTotales.text = '0';
                    racionesController.text = '0';
                    racionesController.text = res;
                    insulina = calcularInsulina();
                  });
                }
              });
            },
            child: Icon(Icons.dining_sharp),
          ),
          const Padding(padding: EdgeInsets.all(10)),
          FloatingActionButton(
            heroTag: 3,
            onPressed: () {
              borrarCampos();
              setState(() {
                insulina = calcularInsulina();
              });
            },
            child: Icon(Icons.delete),
          ),
          const Padding(padding: EdgeInsets.all(10)),
          FloatingActionButton(
            heroTag: 4,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) =>
                      const Ratios(title: 'Edición de Ratios'),
                ),
              ).then((res) {
                leerDatosGuardados();
              });
            },
            child: Icon(Icons.edit),
          ),
          const Padding(padding: EdgeInsets.all(10)),
          FloatingActionButton(
            heroTag: 5,
            onPressed: () {
              setState(() {
                insulina = calcularInsulina();
              });
            },
            child: Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }
}
