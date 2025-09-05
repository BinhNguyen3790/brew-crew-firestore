import 'package:brew_crew_firebase/models/brew.dart';
import 'package:brew_crew_firebase/models/user.dart';
import 'package:brew_crew_firebase/screens/authenticate/authenticate.dart';
import 'package:brew_crew_firebase/screens/authenticate/register.dart';
import 'package:brew_crew_firebase/screens/home/settings_form.dart';
import 'package:brew_crew_firebase/screens/wrapper.dart';
import 'package:brew_crew_firebase/services/auth.dart';
import 'package:brew_crew_firebase/services/database.dart';
import 'package:brew_crew_firebase/shared/loading.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:brew_crew_firebase/screens/home/brew_list.dart';


class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final AuthService _auth = AuthService();

  @override
  Widget build(BuildContext context) {

    final Users? user = Provider.of<Users?>(context);

    void _showSettingsPanel() {
      showModalBottomSheet(
        context: context, 
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
            bottomLeft: Radius.circular(0), 
            bottomRight: Radius.circular(0), 
          ),
        ),
        backgroundColor:Colors.brown[100],
        builder: (context) {
        return Container(
          width: double.infinity, 
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          child: SettingsForm(),
        );
      });
    }

    if (user == null) return const Authenticate();
      return StreamProvider<List<Brew>>.value(
        value: DatabaseService(uid: user.uid).brews,
        initialData: [],
        child: Scaffold(
          backgroundColor: Colors.brown[50],
          appBar: AppBar(
            title: Text("Brew Crew"),
            backgroundColor: Colors.brown[400],
            elevation: 0.0,
            foregroundColor: Colors.white,
            actions: <Widget>[
              TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: Colors.white),
                onPressed: () async {
                  await _auth.signOut();
                },
                icon: Icon(Icons.person),
                label: Text("Logout"),
              ),
              TextButton.icon(
                onPressed: (){
                  _showSettingsPanel();
                },
                icon: Icon(Icons.settings,color: Colors.white,), 
                label: Text(
                  "Settings",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              )
            ],
          ),
          body: Container(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/imgs/coffee_bg.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: BrewList()
            ),
          ),
        ),
      );
  }
}
