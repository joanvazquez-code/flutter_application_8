import 'package:flutter/material.dart';
import 'package:flutter_application_8/colores.dart';

class Pantallatasquespetita extends StatelessWidget {
  const Pantallatasquespetita({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colores.colorPrimario,
        title: Center(
          child: Text(
            'Pantalla Tasques Petita',
            style: TextStyle(color: Colors.amber),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.person, color: Colors.white),
          ),
        ],
      ),
      body: Center(child: Text('Pantalla Tasques Petita')),

      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {},
            backgroundColor: Colors.blue,
            shape: CircleBorder(side: BorderSide(color: Colors.black, width: 2)),
            child: Icon(Icons.favorite),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {},
            backgroundColor: Colors.green,
            shape: CircleBorder(side: BorderSide(color: Colors.black, width: 2)),
            child: Icon(Icons.edit),
          ),
        ],
      ),

      
    );
  }
}
