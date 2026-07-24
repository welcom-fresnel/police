import'package:flutter/material.dart';
import 'package:police_urgence/pagee_client/accueil.dart';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:police_urgence/pagee_client/plainte.dart';
import 'package:police_urgence/pagee_client/risque.dart';
import 'package:police_urgence/pagee_client/signale.dart';
class Application extends StatefulWidget {
  const Application({super.key});

  @override
  State<Application> createState() => _ApplicationState();
}

class _ApplicationState extends State<Application> {
  final page = [
    Accueil(),
    Plainte(),
    RisquePage(),
    SignalePage(),
  ];
  int indexpage = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.policy,
        color: Colors.green,),
        leadingWidth: 50,
        title: const Text('Police',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.white
        ),),
        centerTitle: true,
        backgroundColor: Colors.black,
        elevation: 10,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications,
            color: Colors.green,),
            onPressed: () {
              // Action à effectuer lors de l'appui sur l'icône de notification
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.black,
          image: DecorationImage(
            image: AssetImage('assets/photo/carte.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: page[indexpage],
      ),
      //bouton de navigation
      bottomNavigationBar: ConvexAppBar(
        backgroundColor: Colors.black,
        activeColor: Colors.green,
        color: Colors.white,
        initialActiveIndex: indexpage,
        items: const [
          TabItem(icon: Icons.home_outlined, title: 'Accueil'),
          TabItem(icon: Icons.sync_problem, title: 'Plainte'),
          TabItem(icon: Icons.dangerous_sharp, title: 'Risques'),
          TabItem(icon: Icons.signpost_sharp, title: 'Signalé'),
        ],
        onTap: (index) {
          setState(() {
            indexpage = index;
          });
        },
      ),
      // bouton flottant
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Action à effectuer lors de l'appui sur le bouton flottant
        },
        backgroundColor: Colors.green,
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(20),
            //partie ombre
            boxShadow: [
              BoxShadow(
                color: Colors.green.withOpacity(0.5),
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: const Icon(Icons.messenger_rounded,
        color: Colors.white,),
      ),
      ),
    );
  }
}
