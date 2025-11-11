import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_8/Paginas/PaginaPrincipal/PantallaTasquesGran.dart';
import 'package:flutter_application_8/Paginas/PaginaPrincipal/PantallaTasquesMitjana.dart';
import 'package:flutter_application_8/Paginas/PaginaPrincipal/PantallaTasquesPetita.dart';

void main() {
  runApp(const MainApp());
}

/*
  El que volem: volem carregar tres pantalles diferents,
  segons la mida de la pantalla del dispositiu on s'estigui executant
  l'aplicació.
  - Pantalla petita: mòbil(amplada<600)
  - Pantalla mitjana: tauleta(600<=amplada<1200)
  - Pantalla gran: escriptori(amplada>=1200)

  MediaQuery.of(context).size.width ens dóna l'amplada


Saber orientacion dispositiu:
  =======================================================
  MediaQuery.of(context).orientation
  - Ens diu Orientation.portrait (mòbil vertical) o Orientation.landscape (mòbil horitzontal)
  
  Saber tipus de dispositiu:
  =======================================================
kIsWeb  --> per saber si és web o no
Platform.isAndroid,Platform.isLinux, Platform.isWindows

  */

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {

    final bool dispositiuWeb = kIsWeb; // Ams la bombeta demana un import del package foundation 

    print(MediaQuery.of(context).size.width);
    return MaterialApp(
      home: MediaQuery.of(context).size.width < 600
          ? const Pantallatasquespetita()
          : (MediaQuery.of(context).size.width < 1200
                ? const Pantallatasquesmitjana()
                : const Pantallatasquesgran()),
    );
    /*
    Widget appMobile() {
      return MaterialApp(
        home: const Pantallatasquespetita(),
      );
    } 
    Widget appTablet() {
      return MaterialApp(
        home: const Pantallatasquesmitjana(),
      );
    }
    Widget appDesktop() {
      return MaterialApp(
        home: const Pantallatasquesgran(),
      );
  }
  */
}
}