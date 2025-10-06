import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
      
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(title: 'Mysteri Boxxxxxxxxxx'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var _counter;

  void _zonk() {
    setState(() {

      _counter = "ZONK";
    });
  }

  void _motor() {
    setState(() {

      _counter  = "MOTOR";
    });
  }

  void _mobil(){
    setState((){
      _counter = "MOBIL";
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(widget.title),
      ),
      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('Pilih Salah Satu Tombol Dibawah Ini :'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end, 
        children: [
          FloatingActionButton(
            onPressed: _motor,
            tooltip: 'motor',
            child: const Icon(Icons.close),
            backgroundColor: Colors.grey,
          ),
          SizedBox(width: 16),
          FloatingActionButton(
            onPressed: _zonk,
            tooltip: 'zonk',
            child: const Icon(Icons.close),
            backgroundColor: Colors.grey,
          ),
          SizedBox(width: 16),
          FloatingActionButton(
          onPressed: _mobil,
          tooltip: 'mobil',
          child: const Icon(Icons.close),
          backgroundColor: Colors.grey,
          ),
        ],
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
