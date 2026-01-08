import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class Comp_2  extends StatefulWidget{
  const Comp_2({super.key, required this.title});

  final String title;
  @override
  State<StatefulWidget> createState() => _Comp_2State();
}

class _Comp_2State extends State<Comp_2>{
  static const PADDING = 15.0;

  final TextEditingController binController = TextEditingController();
  String comp1 = "";
  String comp2 = "";

  String comp_1(String number){
    String result = "";
    for(int i = 0; i<number.length; i++){
      result += number[i]=="0" ?"1" : "0";

    }
    debugPrint("C1: $result");
    return result;
  }
  String comp_2(String number){
    String result = "";
    bool doSum = true;
    for(int i = number.length-1; i>=0;i--){
      String char = number[i];
      if(doSum){
        if(char=='0'){
          char = '1';
          doSum = false;
        }else{
          char = '0';
        }
      }
      result = char+result;

    }
    debugPrint("C2: $result");
    return result;
  }

  void binListener(){
    final text = binController.text;

    setState(() {
      if(text.isEmpty){
        comp1 = "";
        comp2 = "";
      }else{
        comp1 = comp_1(text);
        comp2 = comp_2(comp1);
      }

    });
  }




  @override
  void dispose() {
    // TODO: implement dispose
    binController.dispose();
    super.dispose();

  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    binController.addListener(binListener);
  }
  
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(padding: EdgeInsets.all(PADDING),
              child: TextField(
                controller: binController,
                keyboardType: TextInputType.numberWithOptions(),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[01]'))
                ],
                decoration: InputDecoration(
                  border: UnderlineInputBorder(),
                  labelText: "Inserire quì il numero binario su cui fare il complemento a 2(solo numeri interi e positivi)"
                ),

              ),),
            Padding(padding: EdgeInsets.all(PADDING),
              child: Text("Complemento a 1: $comp1")),
            Padding(padding: EdgeInsets.all(PADDING),
                child: Text("Complemento a 2: $comp2")),

          ],
        ),
      )
    );
  }

}