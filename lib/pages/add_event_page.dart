import 'package:flutter/material.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {

  //fonction pour valider l'etat du formulaire
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      child: Form(
        key: _formKey, // cle de l'etat
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(bottom: 10),
              child: TextFormField(
                decoration: InputDecoration(
                  label: Text("Nom Conference"),
                  hintText: "Entrer le nom de la conferencs ",
                  border: OutlineInputBorder(),
                ),

                //Verifier si tout les champ sont rempli
                validator: (value){
                  if (value == null || value.isEmpty){
                    return "Tu dois remplir tout le champ";
                  }
                  return null ;
                },
              ),
            ),

            Container(
              margin: EdgeInsets.only(bottom: 10),
              child: TextFormField(
                decoration: InputDecoration(
                  label: Text("Nom du speaker"),
                  hintText: "Entrer le nom du speaker ",
                  border: OutlineInputBorder(),
                ),

                //Verifier si tout les champ sont rempli
                validator: (value){
                  if (value == null || value.isEmpty){
                    return "Tu dois remplir tout le champ";
                  }
                  return null ;
                },
              ),
            ),

            SizedBox(
              width: double.infinity,
              height: 40,
              child: ElevatedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),

                // Action pour afficher le message lorsqu'on click sur le buton envoyer
                onPressed: (){
                  if (_formKey.currentState!.validate()){
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content:Text("Envoi en cours..."),
                      ),
                    );
                    // pour fermer le clavier losqu'on click sur envoyer
                    FocusScope.of(context).requestFocus(FocusNode());
                  }
                },
                child: Text("Envoyer"),

              ),
            ),
          ],
        ),

      ),
    );
  }
}
