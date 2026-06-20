import 'package:flutter/material.dart';
import 'package:shopping_app_new/view/role_based_login/Admin/screens/add_item.dart';

import '../../../../services/auth_service.dart';
import '../../login_screen.dart';
AuthService _authService= AuthService();
class AdminHomeScreen extends StatelessWidget {
  AdminHomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
          child: Icon(Icons.add,size: 30,color: Colors.white,),
          onPressed: ()async{
        await Navigator.push(context, MaterialPageRoute(builder: (context) => AddItem()));
      }),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child:   Center(
            child: Column(
              children: [
                Spacer(),
                Text("Hello Admin ",style: TextStyle(fontSize: 30),),
                ElevatedButton(onPressed: (){
                  _authService.signOut();
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                }, child: Text("SignOust")),
                Spacer(),

              ],
            ),
          ),
        ),
      ),
    );
  }
}