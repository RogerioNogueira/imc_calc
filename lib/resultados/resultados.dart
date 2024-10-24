// ignore_for_file: sized_box_for_whitespace, duplicate_ignore

import 'package:flutter/material.dart';


class Resultado extends StatelessWidget {
  // ignore: prefer_typing_uninitialized_variables
  final imcinformado;
  // ignore: prefer_typing_uninitialized_variables
  final statusImc;
  // ignore: prefer_typing_uninitialized_variables
  final resumo;
  // ignore: prefer_typing_uninitialized_variables
  final url;

  const Resultado(
      {super.key, this.imcinformado, this.statusImc, this.resumo, this.url});

  

  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 123, 185, 185),
      body: Stack(
        children: [
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height / 6,
                ),
                Container(
                  alignment: Alignment.center,
                  height: MediaQuery.of(context).size.height / 1.3,
                  width: MediaQuery.of(context).size.height / 2.1,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  // ignore: avoid_unnecessary_containers
                  child: Container(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 150),
                      child: Column(
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 50),
                            child: Text(
                              'Seu imc é  ',
                              style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.normal),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Text(
                              imcinformado.toStringAsFixed(2),
                              style: const TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green),
                            ),
                          ),
                          const Text(
                            'Situação ',
                            style: TextStyle(
                                fontSize: 15, fontWeight: FontWeight.normal),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            // ignore: sized_box_for_whitespace
                            child: Container(
                              width: MediaQuery.of(context).size.width / 1.5,
                              child: Text(
                                statusImc,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 20,
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 20, right: 20),
                            // ignore: avoid_unnecessary_containers
                            child: Container(
                              child: const Divider(color: Colors.red),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Container(
                              width: MediaQuery.of(context).size.width / 1.5,
                              child: Text(
                                resumo.toString(),
                                textAlign: TextAlign.justify,
                                style:
                                    const TextStyle(
                                    fontSize: 15,
                                    color:
                                        Color.fromARGB(255, 58, 61, 60)),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Container(
                              width: MediaQuery.of(context).size.width / 1.0,
                              child: TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text(
                                  'Voltar',
                                  style: TextStyle(fontSize: 15),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height / 30,
                ),
                Container(
                  alignment: Alignment.center,
                  height: MediaQuery.of(context).size.height / 2.5,
                  width: MediaQuery.of(context).size.height / 3.3,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 25.0,
                        spreadRadius: 5,
                      )
                    ],
                  ),
                  child: Image.asset(url),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
