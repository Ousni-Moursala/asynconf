import 'package:asynconf/pages/add_event_page.dart';
import 'package:asynconf/pages/event_page.dart';
import 'package:asynconf/pages/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  // POur changer de page
  int _currentIndex = 0 ; //variable

  setCurrentIndex(int index){ //Fonction pour changer l'etat
    setState(() {
      _currentIndex = index;
    });
  }


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Asynconf',
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        appBar: AppBar(
          title:[
            Text("Accueil"),
            Text("Planning"),
            Text("Formulaire"),
          ][_currentIndex],
        ),
        body: [
          HomePage(),
          EventPage(),
          AddEventPage(),
        ][_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setCurrentIndex(index),

          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.grey,
          iconSize: 30,
          elevation: 10,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: "Planning"),
            BottomNavigationBarItem(icon: Icon(Icons.add), label: "Ajout"),
          ],
        ),

      ),
    );
  }
}