import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

// stdless
class _HomeState extends State<Home> {
  String data = "Meni bosing!";
  String data2 = "Men bosildim!";

  Color _rang = Colors.red;
  Color _rang2 = Colors.blueAccent;

  Color _rang3 = Colors.yellow;
  Color _rang4 = Colors.greenAccent;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            "Hello, bugun 19:00da FUTBOL",
            style: TextStyle(
                color: Colors.white,
                fontSize: 25
            ),
          ),
          centerTitle: true,
          backgroundColor: _rang,
        ),
        body: Center(
          child: ElevatedButton(
              onPressed: (){
                setState((){
                  if (data == data2){
                    data = "Meni bosing!";
                  }
                  else{
                    data = data2;
                  }

                  if (_rang == _rang2){
                    _rang = Colors.red;
                  }
                  else{
                    _rang = _rang2;
                  }

                  if (_rang3 == _rang4){
                    _rang3 = Colors.yellow;
                  }
                  else{
                    _rang3 = _rang4;
                  }
                });
              },
              child: Text(data,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 35,
                  fontWeight: FontWeight.bold
                ),
              )
          ),
        ),
      backgroundColor: _rang3,
      floatingActionButton: FloatingActionButton(
        onPressed: (){},
        child: Text("click",
          style: TextStyle(
            color: Colors.white
          ),
        ),
        backgroundColor: _rang,
      ),
    );
  }
}
