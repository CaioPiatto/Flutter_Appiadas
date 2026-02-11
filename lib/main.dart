

import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Appiadas",
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<String> _jokes = ["Piadas 1", "Piada 2", "Piada 3", "Piada 4"];

  String _jokerSelected = "Aqui sera exibida a piada";

  void _tellJoker() {
    setState(() {
      var numberSelected = Random().nextInt(_jokes.length);
    _jokerSelected = _jokes[numberSelected];
  }
    );
  }
    

  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: AppBar(title: Text("Appiadas"),),
      body : Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("image/background_joker.png"),
            fit: BoxFit.cover,
            ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text
          (_jokerSelected, 
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
            color: Colors.orangeAccent,
            ),
           ),

          SizedBox(height: 24,),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(onPressed: _tellJoker, child: Text("Nova piada"))),
         ],
        
        ),

      )
    );
  }
}