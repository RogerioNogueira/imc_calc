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
      drawer: Drawer(
          child: ListView(
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 123, 185, 185),
            ),
            child: Text('Menu'),
          ),
          ListTile(
              leading: Icon(Icons.star),
              title: Text("Favoritos"),
              subtitle: Text("meus favoritos..."),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                debugPrint('toquei no drawer');
              }),
          ListTile(
              leading: Icon(Icons.account_circle),
              title: Text("Perfil"),
              subtitle: Text("Perfil do usuário..."),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.pop(context);
              })
        ],
      )),
   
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
                  if (controleAltura.text.trim().isEmpty) {
                    showDialog(
                      useSafeArea: true,
                      context: context,
                      builder: (BuildContext bc) {
                        return AlertDialog(
                          actions: [
                            const SizedBox(
                              height: 15,
                            ),
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('Favor informe a altura!',
                                    style: TextStyle(fontSize: 20),
                                    textAlign: TextAlign.center),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: const Text(
                                      'Voltar',
                                      style: TextStyle(
                                          fontSize: 17, color: Colors.red),
                                    )),
                              ],
                            )
                          ],
                        );
                      },
                    );
                    return;
                  }
                  if (controlePeso.text.trim().isEmpty) {
                    showDialog(
                      useSafeArea: true,
                      context: context,
                      builder: (BuildContext bc) {
                        return AlertDialog(
                          actions: [
                            const SizedBox(
                              height: 15,
                            ),
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('Favor informe o peso! ',
                                    style: TextStyle(fontSize: 20),
                                    textAlign: TextAlign.center),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: const Text(
                                      'Voltar',
                                      style: TextStyle(
                                          fontSize: 17, color: Colors.red),
                                    )),
                              ],
                            )
                          ],
                        );
                      },
                    );
                    return;
                  } else {
                    alturaInformada = double.parse(controleAltura.text);
                    pesoInformado = double.parse(controlePeso.text);
                    imc.setAltura(alturaInformada);
                    imc.setPeso(pesoInformado);
                    imcCalculado =
                        imc.calculaImc(pesoInformado, alturaInformada);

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
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
