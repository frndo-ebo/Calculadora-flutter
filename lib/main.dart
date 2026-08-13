import 'package:flutter/material.dart';

// Ponto de entrada do aplicativo Flutter
void main() {
  runApp(const MainApp());
}

// App principal que configura MaterialApp
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, 
      home: TelaSoma(), 
    ); // MaterialApp
  }
}

//-----------TELA SOMA------------

class TelaSoma extends StatefulWidget {
  const TelaSoma({super.key});

  @override
  State<TelaSoma> createState() => _TelaSomaState();
}

class _TelaSomaState extends State<TelaSoma> {

  final TextEditingController numero1Controller = TextEditingController();
  final TextEditingController numero2Controller = TextEditingController();

  double resultado = 0;

  void somar() {
    double n1 = double.tryParse(numero1Controller.text) ?? 0;
    double n2 = double.tryParse(numero2Controller.text) ?? 0;

    setState(() {
      resultado = n1 + n2;
    });
  } //somar
  
  void subtracao(){
    double n1 = double.tryParse(numero1Controller.text) ?? 0;
    double n2 = double.tryParse(numero2Controller.text) ?? 0;
    setState(() {
      resultado = n1 - n2;
    });
  }
  
  void multiplicacao(){
    double n1 = double.tryParse(numero1Controller.text) ?? 0;
    double n2 = double.tryParse(numero2Controller.text) ?? 0;
    setState(() {
      resultado = n1 * n2;
    });
  }
  
  void divisao(){
    double n1 = double.tryParse(numero1Controller.text) ?? 0;
    double n2 = double.tryParse(numero2Controller.text) ?? 0;
    setState(() {
      resultado = n1 / n2;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 160, 179, 223),
      appBar: AppBar(
        title: const Text(
          'Operações matemáticas', 
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 3, 3, 3),
      ), // AppBar

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: numero1Controller,
              decoration: const InputDecoration(
                labelText: 'Digite o primeiro número',
                border: OutlineInputBorder(),
              ), // InputDecoration
              keyboardType: TextInputType.number, // Abre teclado numérico
            ), // TextField
            const SizedBox(height: 40),

            TextField(
              controller: numero2Controller,
              decoration: const InputDecoration(
                labelText: 'Digite o segundo número',
                border: OutlineInputBorder(),
              ), // InputDecoration
              keyboardType: TextInputType.number,
            ), // TextField
            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: somar,
                  child: const Text('Somar'),
                ), // ElevatedButton
                ElevatedButton(
                  onPressed: subtracao,
                  child: const Text('Subtrair'),
                ), // ElevatedButton
                ElevatedButton(
                  onPressed: multiplicacao,
                  child: const Text('Multiplicar'),
                ), // ElevatedButton
                ElevatedButton(
                  onPressed: divisao,
                  child: const Text('Dividir'),
                ), // ElevatedButton
              ],
            ), // Row
            const SizedBox(height: 40),

            Text(
              'Resultado: $resultado',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ), // TextStyle
            ), // Text
          ], // children
        ), // Column
      ), // Padding
    ); // Scaffold
  } // Widget
} // _TelaSomaState