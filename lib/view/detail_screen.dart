import 'package:differentbyte/usermodel.dart';
import 'package:flutter/material.dart';

class UserDetailsScreen extends StatefulWidget {
  final UserModel user;
  const UserDetailsScreen({super.key,required this.user});

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage("${widget.user.avatarUrl}"),
            ),
            SizedBox(height: 10,),
            Text("Name : ${widget.user.login??"name"} "),
             SizedBox(height: 10,),
            Text("Bio : ${widget.user.bio??"name"}"),
             SizedBox(height: 10,),
            Text("Number of Public Repo's: ${widget.user.publicRepos?.toString()??"name"}"),
        
          ],
        ),
      ),
    );
  }
}