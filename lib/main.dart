
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'PageRoute.dart';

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

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const PageRoutes(title: 'Bin converter!'),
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

  FocusNode focus = FocusNode();
  static const PADDING = 15.0;
  static const PRECISION = 10;


  int? tapper;



  final Map<int, String> simbolsHexe = {
    10: 'A',
    11: 'B',
    12: 'C',
    13: 'D',
    14: 'E',
    15: 'F'
  };

  final numberController = TextEditingController();
  final binController = TextEditingController();
  final octalController = TextEditingController();
  final hexaController = TextEditingController();

  String calculaiteIntegerPart(int divisor, int number){

    String result = "";
    while(number>=1){
      int r = number%divisor;
      String caracter = (r<10) ? r.toString() : simbolsHexe[r]!;
      result += caracter;
      print("$divisor: $caracter");
      number = (number-r)~/divisor;

    }
    var caratteri = result.split('');




    return caratteri.reversed.join();

  }



  String getParteDecimale(int divisor, double number){

    String result = "";
    int i = 0;

    while(i<PRECISION){
      number = number*divisor;
      //print("Iterazione: $i $number");
      //hexaController.text = number.toString();
      String str = number.toString();
      if(!str.contains(".")){
        str = "$str.0";
      }
      
      var tempResult = str.split(".");
      result += (int.parse(tempResult[0])<10)?tempResult[0] : simbolsHexe[int.parse(tempResult[0])]!;
      if(int.parse(tempResult[1])==0) {
        break;
      }

      number = double.parse("0.${tempResult[1]}");
      i++;
    }
    return result;
  }
  String getDivision(int divisor){
    if(!numberController.text.contains('.')){
      int number = int.parse(numberController.text);
      return calculaiteIntegerPart(divisor,number);

    }else{
      double number = double.parse(numberController.text);

      var parts = number.toString().split('.');
      String intPart = calculaiteIntegerPart(divisor, int.parse(parts[0]));
      String decimalPart = getParteDecimale(divisor, double.parse("0.${parts[1]}"));
      return "$intPart.$decimalPart";


    }

  }


  int getINtegerNumber(String number, int base){
    int numberLenght = number.length;
    int result = 0;
    for(int i = 0; i<numberLenght; i++){
      String caracter = number[i];
      if(simbolsHexe.containsValue(caracter)){
        int valueCaracter = simbolsHexe.keys.firstWhere((k) => simbolsHexe[k] == caracter, orElse: ()=>0);
        result += valueCaracter*pow(base, numberLenght-i-1).toInt();
      }else{
        int valueCaracter = int.parse(caracter);
        result += valueCaracter*pow(base, numberLenght-i-1).toInt();
      }
    }
    return result;
  }
  
  double getDecimalNumber(String number, int base){
    int numberLenght = number.length;
    double result = 0.0;
    for(int i = 0; i<numberLenght; i++){
      String caracter = number[i];
      int valueCaracter = simbolsHexe.keys.firstWhere((k) => simbolsHexe[k] == caracter, orElse: ()=>int.parse(caracter));
      result += valueCaracter*pow(base, -1*(i+1)).toDouble();
    }
    return result;
    
  }




  void decimalToBin(){

    var number = getDivision(2);
    binController.text = number;
  }
  void decimalToOcta(){

    var number = getDivision(8);
    octalController.text = number;
  }

  void decimalToHexe(){

    var number = getDivision(16);
    hexaController.text = number;
  }

  void binToDecimal(){
    if(binController.text.contains('.')){

      //if(binController.text[0] == '.') binController.text = "0${binController.text}";
      var parts = binController.text.split('.');

      int integerPart = getINtegerNumber(parts[0], 2);
      print(integerPart);
      double decimalPart = getDecimalNumber(parts[1], 2);
      print(decimalPart);
      double result = integerPart+decimalPart;
      numberController.text = "$result";
    }else{
      int number = getINtegerNumber(binController.text, 2);
      numberController.text = "$number";
    }
  }

  void octaToDecimal(){
    if(octalController.text.contains('.')){

      //if(binController.text[0] == '.') binController.text = "0${binController.text}";
      var parts = octalController.text.split('.');

      int integerPart = getINtegerNumber(parts[0], 8);
      print(integerPart);
      double decimalPart = getDecimalNumber(parts[1], 8);
      print(decimalPart);
      double result = integerPart+decimalPart;
      numberController.text = "$result";
    }else{
      int number = getINtegerNumber(octalController.text, 8);
      numberController.text = "$number";
    }
  }

  void hexaToDecimal(){
    if(hexaController.text.contains('.')){

      //if(binController.text[0] == '.') binController.text = "0${binController.text}";
      var parts = hexaController.text.toUpperCase().split('.');

      int integerPart = getINtegerNumber(parts[0], 16);
      print(integerPart);
      double decimalPart = getDecimalNumber(parts[1], 16);
      print(decimalPart);
      double result = integerPart+decimalPart;
      numberController.text = "$result";
    }else{
      int number = getINtegerNumber(hexaController.text.toUpperCase(), 16);
      numberController.text = "$number";
    }
  }

  void eventTextForm(){
    switch(tapper){
      case 1:
        decimalToBin();
        decimalToOcta();
        decimalToHexe();
        break;
      case 2:
        binToDecimal();
        decimalToOcta();
        decimalToHexe();
        break;
      case 3:
        octaToDecimal();
        decimalToBin();
        decimalToHexe();
        break;
      case 4:
        hexaToDecimal();
        decimalToBin();
        decimalToOcta();
    }
  }

  void focusChanged(){
    debugPrint("Focus: ${focus.hasFocus.toString()}");
  }

  @override
  void initState(){
    super.initState();

    numberController.addListener(eventTextForm);
    binController.addListener(eventTextForm);
    octalController.addListener(eventTextForm);
    hexaController.addListener(eventTextForm);
    focus.addListener(focusChanged);
  }

  @override
  void dispose(){
    numberController.dispose();
    binController.dispose();
    octalController.dispose();
    hexaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual,
        child: Column(

          mainAxisAlignment: .start,
          spacing: 2,
          children: [
            Padding(
                padding: EdgeInsets.all(PADDING),
                child: TextField(
              keyboardType: TextInputType.number,

              controller: numberController,
              focusNode: focus,
              onTap: ()=>tapper=1,

              decoration: const InputDecoration(
                border: UnderlineInputBorder(),
                labelText: "Inserisci un numero decimale!"
              ),
            )),
            Padding(padding: EdgeInsets.all(PADDING),
              child: TextField(
              keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[01.]'))
                ],
              controller: binController,
              onTap: ()=>tapper=2,
              decoration: const InputDecoration(
                  border: UnderlineInputBorder(),
                  labelText: "Inserisci un numero binario!"
              ),
            )),
            
            Padding(padding: EdgeInsets.all(PADDING), 
              child:TextField(
              keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-7.]'))
                ],
              controller: octalController,
              onTap: ()=>tapper=3,
              decoration: const InputDecoration(
                  border: UnderlineInputBorder(),
                  labelText: "Inserisci un numero ottale!"
              ),
            )),
            Padding(padding: EdgeInsets.all(PADDING),
                child:TextField(
              controller: hexaController,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9a-fA-F.]'))
                  ],
              onTap: ()=>tapper=4,
              decoration: const InputDecoration(
                  border: UnderlineInputBorder(),
                  labelText: "Inserisci un numero esadecimale!"
              ),
            )),

          ],
        ),
      ),

    );
  }
}
