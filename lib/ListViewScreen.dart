import 'package:flutter/material.dart';

import 'model/user_model.dart';

class Listviewscreen extends StatefulWidget {
  const Listviewscreen({super.key});

  @override
  State<Listviewscreen> createState() => _ListviewscreenState();
}

class _ListviewscreenState extends State<Listviewscreen> {
  List<UserModel> users = [
    UserModel(
      id: 1,
      name: "Heba",
      email: "hebaarabiyat@yahoo.com",
      imageURL: "assets/images/balqa.png",
    ),
    UserModel(
      id: 2,
      name: "Sara",
      email: "sara@example.com",
      imageURL: "assets/images/balqa.png",
    ),
    UserModel(
      id: 3,
      name: "Lina",
      email: "lina@example.com",
      imageURL: "assets/images/balqa.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(users[index].imageURL??"assets/images/balqa.png"),
              ),
              title: Text(users[index].name ??""),
              subtitle: Text(users[index].email ??""),
            ),
          );
        },
      ),
    );
  }
}