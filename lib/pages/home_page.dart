import 'package:flutter/material.dart';

import 'event_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return  Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/images/logo1.jpeg"),

          Text("Asynconf 2026",
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text("Salon visuel informatique. Du 21 au 30 novembre 2026.",
            style: TextStyle(
              fontSize: 24,
            ),
            textAlign: TextAlign.center,
          ),

          //const SizedBox(height: 16,),
         // Padding(padding: EdgeInsets.only(top: 20)),

          // ElevatedButton.icon(onPressed: () {
          //   Navigator.push(
          //     context,
          //     PageRouteBuilder(
          //         pageBuilder: (_,__,___) => EventPage()
          //     ),
          //   );
          // },
          //
          //   style: OutlinedButton.styleFrom(
          //     padding: EdgeInsets.all(20),
          //     side: BorderSide(color: Colors.transparent),
          //     backgroundColor: Colors.green,
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadius.circular(5),
          //     ),
          //   ),
          //
          //   label: Text("Afficher le planning",
          //     style: TextStyle(color: Colors.white, fontSize: 20),
          //   ),
          //   icon: Icon(Icons.calendar_month, color: Colors.white,),
          //
          // ),



        ],
      ),
    );
  }
}