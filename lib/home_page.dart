import 'package:flutter/material.dart';
import 'package:imccalc/classes/calculos.dart';
import 'package:imccalc/resultados/resultados.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var controleAltura = TextEditingController();
  double alturaInformada = 0.00;
  double pesoInformado = 0.00;
  double imcCalculado = 0.00;
  var controlePeso = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  limpacampos() {
    controleAltura.text = '';
    controlePeso.text = '';
  }

  validateInput() {
    bool ret = true;

    if (controleAltura.text.isEmpty) {
      ret = false;
      const SnackBar(
        content: Row(
          children: [Text('Impossível realizar cálculos sem valores! ')],
        ),
      );
      return ret;
    } else {
      if (controlePeso.text.isEmpty) {
        const SnackBar(
          content: Row(
            children: [Text('Impossível realizar cálculos sem valores! ')],
          ),
        );
        return ret;
      } else {
        return true;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var imc = Imc(pesoInformado, alturaInformada);
    controleAltura.text = '';
    controlePeso.text = '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('IMC'),
      ),
      drawer: const Drawer(
        child: Text('...'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(
              height: 15,
            ),
            const Center(
                child: Text('O que é IMC ?',
                    style:
                        TextStyle(fontSize: 14, fontWeight: FontWeight.bold))),
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                child: Text(
                  'O Índice de Massa Corporal (IMC) é uma medida fundamental para avaliar o estado nutricional de um indivíduo, ajudando a identificar se está acima ou abaixo do peso',
                  style: TextStyle(fontSize: 12),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
            const SizedBox(
              height: 50,
            ),
            Container(
                margin: const EdgeInsets.symmetric(horizontal: 70),
                child: TextField(
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontSize: 30),
                  maxLength: 4,
                  controller: controleAltura,
                  textAlign: TextAlign.center,
                )),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.height),
                Text(
                  'Altura(Mt)',
                  style: TextStyle(fontSize: 12),
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            Container(
                margin: const EdgeInsets.symmetric(horizontal: 70),
                child: TextField(
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontSize: 30),
                  maxLength: 4,
                  controller: controlePeso,
                  textAlign: TextAlign.center,
                )),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.balance),
                Text(
                  '  Peso(kg)',
                  style: TextStyle(fontSize: 12),
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
            const SizedBox(
              height: 80,
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 30),
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.black,
                    backgroundColor: const Color.fromARGB(255, 123, 185, 185)),
                child: const Text('Calcular '),
                onPressed: () {
                  setState(() {
                    if (controleAltura.text.trim().isEmpty) {
                      return;
                    } else {
                       if (controlePeso.text.trim().isEmpty) {
                        debugPrint('eu onda é essa ');
                      return;
                      }
                         
                        alturaInformada = double.parse(controleAltura.text);
                        pesoInformado = double.parse(controlePeso.text);
                        imc.setAltura(alturaInformada);
                        imc.setPeso(pesoInformado);
                        imcCalculado = imc.calculaImc(pesoInformado, alturaInformada);
                    }
                    },
                  );

                  var parametro = imc.retornaStatus(imcCalculado); 

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Resultado(
                        imcinformado: imcCalculado,
                        resumo: parametro['resumo'],
                        statusImc: parametro['status'],
                        url: parametro['url'],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
