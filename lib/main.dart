import 'package:brew_crew_firebase/models/user.dart';
import 'package:brew_crew_firebase/screens/authenticate/authenticate.dart';
import 'package:brew_crew_firebase/screens/home/home.dart';
import 'package:brew_crew_firebase/screens/wrapper.dart';
import 'package:brew_crew_firebase/services/auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

void main()  async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
const MyApp({ Key? key }) : super(key: key);

  @override
  Widget build(BuildContext context){
    return StreamProvider<Users?>.value(
      value: AuthService().user,
      initialData: null,
      child: MaterialApp(
        home: Wrapper(),
      ),
    );
  }
}