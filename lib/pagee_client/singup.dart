import 'package:flutter/material.dart';
import 'package:police_urgence/pagee_client/client.dart';
//import 'package:police_urgence/database/database.dart';

class SingupPage extends StatefulWidget {
  const SingupPage ({super.key});
  @override
  State<SingupPage> createState (){
    return _SingupPageState();
  }
}

class _SingupPageState extends State<SingupPage>{
  final _formkey = GlobalKey<FormState>();
  final _nomcontroller = TextEditingController();
  final _prenomcontroller = TextEditingController();
  final _datenaissance = TextEditingController();
  final _sexecontroler = TextEditingController();
  final _motdepassecontroller = TextEditingController();
    final _confirmecontroller = TextEditingController();

  bool _isCoscare = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            margin: const EdgeInsets.only(top: 50),
            padding: const EdgeInsets.all(16.0),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(8.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //appel des widgets
                premiereligne,
                SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    //color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Column(
                    children: [
                      photoPolicier,
                      SizedBox(height: 20),
                      Container(
                      child: Form(
                      key: _formkey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _nomcontroller,
                            style: TextStyle(
                              color: Colors.white
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Votre Nom',
                              labelStyle: TextStyle(color: Colors.white),
                              hintText: "Saisissez votre nom",
                              prefixIcon: Icon(Icons.person,
                                color: Colors.white,
                              ),
                            ),
                            validator: (value){
                              if (value!.isEmpty){
                                return "Ton nom est obligatoire";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16.0),
                          TextFormField(
                            controller: _prenomcontroller,
                            style: TextStyle(
                              color: Colors.white
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Votre Prenom',
                              labelStyle: TextStyle(color: Colors.white),
                              hintText: "Saisissez votre nom",
                              prefixIcon: Icon(Icons.person,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16.0),
                          TextFormField(
                            controller: _datenaissance,
                            style: TextStyle(
                              color: Colors.white
                            ),
                            keyboardType: TextInputType.datetime,
                            decoration: const InputDecoration(
                              labelText: 'Votre Date',
                              labelStyle: TextStyle(color: Colors.white),
                              hintText: "Saisissez votre date de naissance",
                              prefixIcon: Icon(Icons.person,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16.0),
                          TextFormField(
                            controller: _sexecontroler,
                            style: TextStyle(
                              color: Colors.white
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Votre sexe',
                              labelStyle: TextStyle(color: Colors.white),
                              hintText: "Saisissez votre sexe",
                              prefixIcon: Icon(Icons.person,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          TextFormField(
                            controller: _motdepassecontroller,
                            obscureText: _isCoscare,
                            obscuringCharacter: "X",
                            style: TextStyle(
                              color: Colors.white
                            ),
                            decoration: InputDecoration(
                              hintText: "Saisissez votre mot de passe",
                              labelText: 'Mot de Passe',
                              labelStyle: TextStyle(color: Colors.white),
                              prefixIcon: Icon(Icons.key,
                                color: Colors.green,
                              ),
                              suffixIcon: IconButton(
                                      icon: Icon(
                                        _isCoscare ? Icons.visibility : Icons.visibility_off,
                                        color: Colors.white,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _isCoscare = !_isCoscare;
                                        });
                                      },
                                    ),
                            ),
                            validator: (value){
                              if (value!.isEmpty){
                                return "Ton mot de passe est obligatoire";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 20,),
                          TextFormField(
                            controller: _confirmecontroller,
                            obscureText: _isCoscare,
                            obscuringCharacter: "X",
                            style: TextStyle(
                              color: Colors.white
                            ),
                            decoration: InputDecoration(
                              hintText: "Confirmé votre mot de passe",
                              labelText: 'Confirmé',
                              labelStyle: TextStyle(color: Colors.white),
                              prefixIcon: Icon(Icons.key,
                                color: Colors.green,
                              ),
                              suffixIcon: IconButton(
                                      icon: Icon(
                                        _isCoscare ? Icons.visibility : Icons.visibility_off,
                                        color: Colors.white,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _isCoscare = !_isCoscare;
                                        });
                                      },
                                    ),
                            ),
                            validator: (value){
                              if (_confirmecontroller != _motdepassecontroller){
                                return "Ton mot de passe est different"
                                "Saisir a nouveau";
                              }
                              return null;
                            },
                          ),
                          
                        ],
                      )),
                    ),
                      SizedBox(height: 16.0),
                        const SizedBox(height: 16.0),
                        ElevatedButton(
                          onPressed: () async {
                            // fonction
                            if (_formkey.currentState!.validate()){
                            //envoi des données dans la base de donnée
                              // final dbHelper = DatabaseHelper();
                              // await dbHelper.insertVerse({
                              //   'book': bookController.text,
                              //   'chapter': int.parse(chapterController.text),
                              //   'verse': int.parse(verseController.text),
                              //   'text': textController.text,
                              // });
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Connexion réussie"),
                                  duration: Duration(seconds: 5),
                                ),
                              );
                              Navigator.pushNamed(
                                context, '/application',
                              );
                            }else{
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Tous les champs sont obligatoires"),
                                  duration: Duration(seconds: 5),
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:  Colors.green,
                            padding: const EdgeInsets.only(left: 90.0, right: 90.0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                          ),
                          child: const Text('Crée',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      const SizedBox(height: 20,)
                      ],
                  ),
                ),
                // formulaire,
                

              ],
            ),
          )
        ),
      ),
    );
  }
}