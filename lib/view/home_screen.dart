import 'package:differentbyte/services.dart';
import 'package:differentbyte/usermodel.dart';
import 'package:differentbyte/view/detail_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController usernameContrl = TextEditingController();
  UserModel? user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          TextFormField(
            
            controller: usernameContrl,
            decoration: InputDecoration(
              
            ),
            ),
          ElevatedButton(
            onPressed: () async {
              var response = await ApiServices.searchFuntion(usernameContrl.text.trim());
              if (response != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return UserDetailsScreen(user: response);
                    },
                  ),
                );
              } else {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(title: Text("Error"), content: Text("User not found"));
                  },
                );
              }
            },
            child: Text("Search User"),
          ),
        ],
      ),
    );
  }
}
