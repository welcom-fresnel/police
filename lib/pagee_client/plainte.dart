import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class Plainte extends StatefulWidget {
  const Plainte({super.key});

  @override
  State<Plainte> createState() => _PlainteState();
}

class _PlainteState extends State<Plainte> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          margin: const EdgeInsets.only(top: 30),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.green.withOpacity(0.5),
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Column(
            children: [
              const Text(
                'Porter plainte',
                style: TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              // Partie spéciale formulaire
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Form(
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: 'Nom',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: 'Prénom',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        decoration: InputDecoration(
                          hintMaxLines: 90,
                          labelText: 'Description de la plainte',
                          suffixIcon: IconButton(
                            onPressed: (){},
                            icon: const Icon(Icons.mic,
                            size: 30,
                            color: Colors.green,),
                          ),
                          border: OutlineInputBorder(),
                        ),
                        maxLines: 5,
                      ),
                      const SizedBox(height: 20),
                      //partie insinrtion de photo et de viedeo
                        ElevatedButton(
                        onPressed: () async {
                          // Ajoutez en haut du fichier : import 'package:image_picker/image_picker.dart';
                          final ImagePicker picker = ImagePicker();
                          final XFile? file = await picker.pickImage(
                          source: ImageSource.gallery,
                          );
                          // Pour choisir une vidéo, pickVideo à la place
                          // final XFile? file = await picker.pickVideo(source: ImageSource.gallery);
                          if (file != null) {
                          // Traitez le fichier sélectionné ici
                          }
                        },
                        child: const Text('Ajouter une photo/vidéo'),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          // Action à effectuer lors de l'envoi du formulaire
                        },
                        child: const Text('Envoyer'),
                      ),
                    ],
                  ),)
                )
             ],
            ),
          ),
        ),
      ),
    );
  }
}