import 'package:flutter/material.dart';

class EventPage extends StatefulWidget {
  const EventPage({super.key});

  @override
  State<EventPage> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {

  final events = [
    {
      "speaker": "Ousni Boyka",
      "date": "18h-18h30",
      "subjet": "developpement mobile",
      "avatar": "logo",
    },
    {
      "speaker": "Damien Cavailles",
      "date": "17h-17h30",
      "subjet": "developpement mobile",
      "avatar": "logo",
    },
    {
      "speaker": "Moursala Dollard",
      "date": "20h-21h30",
      "subjet": "Rama Oussen App",
      "avatar": "logo",
    },
    {
      "speaker": "Diffend inteligence",
      "date": "13h-14h30",
      "subjet": "A la decouverte de IA",
      "avatar": "logo",
    },

  ];
  

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context,index){
          final event = events[index];
          final avatar = event['avatar'];
          final speaker = event['speaker'];
          final date = event['date'];
          final subjet = event['subjet'];

          return Card(
            child: ListTile(
              leading: Image.asset("assets/images/$avatar.jfif"),
              title: Text("$speaker $date"),
              subtitle: Text("$subjet"),
              trailing: Icon(Icons.info),
            ),
          );
        },

      ),
    );
  }
}

  

// Card(
//   child: ListTile(
//     leading: Image.asset("assets/images/logo1.jpeg"),
//     title: Text("Deffend inteligence (18h-18h30)"),
//     subtitle: Text("Rama Oussen App"),
//     trailing: Icon(Icons.more_vert),
//   ),
// ),
//
// Card(
//   child: ListTile(
//     leading: Image.asset("assets/images/logo.jfif"),
//     title: Text("Ousni Boyka"),
//     subtitle: Text("Le code legacy"),
//     trailing: Icon(Icons.info),
//   ),
// ),