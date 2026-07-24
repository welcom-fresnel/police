import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

class ClientPage extends StatefulWidget {
  const ClientPage({Key? key}) : super(key: key);

  @override
  State<ClientPage> createState() => _ClientPageState();
}

class _ClientPageState extends State<ClientPage> {
  final _formkey = GlobalKey<FormState>();
  final _nomcontroller = TextEditingController();
  final _motdepassecontroller = TextEditingController();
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
                          
                        ],
                      )),
                    ),
                      SizedBox(height: 16.0),
                        TextButton(
                          onPressed: () {
                            // fonction
                            
                          },
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.only(left: 50.0, right: 50.0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                          ),
                          child: const Text(
                            'Mot de passe oublié ?',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.0,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16.0),
                        ElevatedButton(
                          onPressed: () {
                            // fonction
                            if (_formkey.currentState!.validate()){
                            //fonction
                              Navigator.pushNamed(
                                context, '/application',
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Connexion réussie"),
                                  duration: Duration(seconds: 5),
                                ),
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
                          child: const Text('Login',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        
                        //creée un compte
                        const SizedBox(height: 16.0),
                        TextButton(
                          onPressed: () {
                            // fonction
                            
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:  Colors.white,
                            
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                          ),
                          child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            const SizedBox(width: 15.0, height: 9.0),
                            const Text(
                              'Crée',
                              style: TextStyle(fontSize: 18.0,
                              color: Colors.black),
                              selectionColor: Colors.black,
                            ),
                            const SizedBox(width: 9.0, height: 9.0),
                            DefaultTextStyle(
                              style: const TextStyle(
                                fontSize: 18.0,
                                fontFamily: 'Horizon',
                                color: Colors.green,
                              ),
                              child: AnimatedTextKit(
                                animatedTexts: [
                                  RotateAnimatedText('Votre Compte'),
                                  RotateAnimatedText('Votre Sécurité'),
                                  RotateAnimatedText('Votre Confiance'),
                                ],
                                pause: const Duration(seconds: 2),
                                onTap: () {
                                  print("Tap Event");
                                },
                              ),
                            ),
                          ],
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

Widget premiereligne = Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    AnimatedTextKit(
      animatedTexts: [
        TypewriterAnimatedText('Application de la police',
          textStyle: const TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
          speed: const Duration(milliseconds: 200),
        ),
        TypewriterAnimatedText('La sécurité est notre priorité',
          textStyle: const TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
          speed: const Duration(milliseconds: 200),
        ),
        TypewriterAnimatedText('Connectez-vous pour signaler un incident',
          textStyle: const TextStyle(
            fontSize: 10.0,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
          speed: const Duration(milliseconds: 200),
        ),

      ],
    ),

    IconButton(
      icon: const Icon(Icons.help,
        color: Colors.green,
      ),
      onPressed: () {
        // action pour le bouton d'aide
      },
    ),
  ],
);

// photo des policiers

Widget photoPolicier = Padding(
  padding: const EdgeInsets.all(16.0),
  child: CircleAvatar(
  radius: 50.0,
  backgroundColor: Colors.green,
  child: const Icon(
    Icons.policy,
    size: 100.0,
    color: Colors.black,
  ),),
);

// Widget pour le formulaire


