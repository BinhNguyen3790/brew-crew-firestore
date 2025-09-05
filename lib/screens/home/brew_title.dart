import 'package:brew_crew_firebase/models/brew.dart';
import 'package:flutter/material.dart';

class BrewTitle extends StatelessWidget {
const BrewTitle({ Key? key, required this.brew }) : super(key: key);

  final Brew brew;

  @override
  Widget build(BuildContext context){
    return Padding(
      padding: EdgeInsets.only(top: 8),
      child: Card(
        margin: EdgeInsets.fromLTRB(20, 6, 20, 0),
        child: ListTile(
          leading: CircleAvatar(
            radius: 25,
            backgroundColor: Colors.brown[brew.strength],
            backgroundImage: AssetImage("assets/imgs/coffee_icon.png"),
          ),
          title: Text(brew.name),
          subtitle:  Text("Takes ${brew.sugars} sugar(s)"),
        ),
      ),
    );
  }
}