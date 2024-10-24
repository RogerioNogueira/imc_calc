import 'package:flutter/material.dart';
import 'package:imccalc/classes/imagens.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imccalc/home_page.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}



class _SplashState extends State<Splash> {
  
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: Colors.white),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(
            height: 100,
          ),
          Text(
            'Cálculo de imc',
            style: GoogleFonts.lato(
              textStyle: Theme.of(context).textTheme.displayLarge,
              fontSize: 48,
              fontWeight: FontWeight.w700,
              fontStyle: FontStyle.italic,
            ),
          ),
          const Text('Índice de massa corporal',
              style: TextStyle(
                  decoration: TextDecoration.none,
                  fontSize: 20,
                  color:Color.fromARGB(255, 123, 185, 185),
                  fontWeight: FontWeight.w700,
                  fontStyle: FontStyle.normal)),
          const SizedBox(
            height: 50,
          ),
          
          Center(child: Container(
             width: 300,
             child: Image.asset(AppImage.logo))),

          const SizedBox(
            height: 120,
          ),
          ElevatedButton.icon(
            onPressed: () {

              Navigator.push(context, MaterialPageRoute(builder: (context)=>const HomePage()));           },
            icon: const Icon(Icons.arrow_forward),
            label:  const Text('Realizar cálculo',style: TextStyle(color: Colors.black87),),
            iconAlignment: IconAlignment.end,
            style:TextButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 123, 185, 185), 
            iconColor: Colors.black87
            //
          )
          ), 
           
          
        ],
      ),
    );
  }
}
