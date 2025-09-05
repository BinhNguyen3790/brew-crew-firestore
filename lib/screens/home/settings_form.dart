import 'package:brew_crew_firebase/models/user.dart';
import 'package:brew_crew_firebase/screens/authenticate/authenticate.dart';
import 'package:brew_crew_firebase/services/database.dart';
import 'package:brew_crew_firebase/shared/constants.dart';
import 'package:brew_crew_firebase/shared/loading.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsForm extends StatefulWidget {
  const SettingsForm({ Key? key }) : super(key: key);

  @override
  _SettingsFormState createState() => _SettingsFormState();
}

class _SettingsFormState extends State<SettingsForm> {

  final _formKey = GlobalKey<FormState>();
  final List<String> sugars = ['0','1', '2', '3','4',];

  String? _curentName;
  String? _curentSugars;
  int? _curentStrength;

  @override
  Widget build(BuildContext context) {

    final Users? user = Provider.of<Users?>(context);

    if (user == null) return const Authenticate();
    return StreamBuilder<UserData>(
      stream: DatabaseService(uid: user.uid).userData,
      builder: (context, snapshot) {
        if(snapshot.hasData) {
          UserData userData = snapshot.data as UserData;
          return Form(
            key: _formKey,
            child: Column(
              children: <Widget>[
                Text(
                  "Update your brew settings.",
                  style: TextStyle(fontSize: 18),
                ),
                SizedBox(height: 20),
                TextFormField(
                  decoration: textInputDecoration,
                  initialValue: userData.name,
                  validator: (val) => val == null || val.isEmpty ? "Please enter a name" : null,
                  onChanged: (val) => setState(() { _curentName = val; }),
                ),
                SizedBox(height: 20),
                DropdownButtonFormField(
                  decoration: textInputDecoration,
                  value: _curentSugars ?? userData.sugars,
                  validator:
                      (val) => val == null ? "Please select sugar" : null,
                  items:
                      sugars.map((sugar) {
                        return DropdownMenuItem(
                          value: sugar,
                          child: Text("$sugar sugars"),
                        );
                      }).toList(),
                  onChanged:
                      (val) => setState(() {
                        _curentSugars = val;
                      }),
                ),
                SizedBox(height: 20),
                Slider(
                  min: 100,
                  max: 900,
                  divisions: 8,
                  activeColor: Colors.brown[_curentStrength ?? userData.strength],
                  inactiveColor: Colors.brown[_curentStrength ?? userData.strength],
                  value: (_curentStrength ?? userData.strength).toDouble(),
                  onChanged: (val) => setState(() { _curentStrength = val.round(); }),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown[400],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  onPressed: () async {
                    if(_formKey.currentState!.validate()) {
                      await DatabaseService(uid: user.uid).updateUserData(
                        sugars: _curentSugars ?? userData.sugars,
                        name: _curentName ?? userData.name,
                        strength: _curentStrength ?? userData.strength,
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: Text("Update", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          );
        } else {
          return Loading();
        };
      }
    );
  }
}