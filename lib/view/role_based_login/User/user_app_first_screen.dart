import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../services/auth_service.dart';
import '../login_screen.dart';
AuthService _authService= AuthService();

class UserAppFirstScreen extends StatefulWidget {
  const UserAppFirstScreen({super.key});

  @override
  State<UserAppFirstScreen> createState() => _UserAppFirstScreenState();
}

class _UserAppFirstScreenState extends State<UserAppFirstScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        title: Text("User App"),


      ),
      body:
      Center(
        child: Column(
          children: [
            Spacer(),
            Text("Hello User",style: TextStyle(fontSize: 30),),
            ElevatedButton(onPressed: (){
              _authService.signOut();
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
            }, child: Text("SignOust")),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
