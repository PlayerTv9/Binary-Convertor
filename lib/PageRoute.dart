import 'package:flutter/material.dart';

import 'main.dart';
import '2_comp.dart';

class PageRoutes  extends StatefulWidget{
  const PageRoutes({super.key, required this.title});

  final String title;
  @override
  State<StatefulWidget> createState() => _routePageState();
}

class _routePageState extends State<PageRoutes>{
  int index = 0;

  static List<Widget> widgetOptions = <Widget>[
    MyHomePage(title: "Convertitore Binario"),
    Comp_2(title: "Compl a 2")
  ];
  void onElementTapped(int i){
    setState(() {
      index = i;
    });
  }
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(

      body: widgetOptions.elementAt(index),
        bottomNavigationBar: BottomNavigationBar(items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Binary converter'
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.looks_two),
              label: 'Comp. 2'
          )
        ],
        currentIndex: index,
        onTap: onElementTapped,),
    );
  }

}