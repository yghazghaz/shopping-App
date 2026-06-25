import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import 'package:shopping_app_new/view/role_based_login/Admin/screens/admin_home_screen.dart';
import 'package:shopping_app_new/view/role_based_login/User/user_app_first_screen.dart';
import 'package:shopping_app_new/view/role_based_login/login_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProviderScope(child: MaterialApp(debugShowCheckedModeBanner: false, home:AuthStateHandlerState()));
  }
}


class AuthStateHandlerState extends StatefulWidget {
  const AuthStateHandlerState({super.key});

  @override
  State<AuthStateHandlerState> createState() => _AuthStateHandlerStateState();
}

class _AuthStateHandlerStateState extends State<AuthStateHandlerState> {
  User? _currentUser ;
  String? _userRole ;

  @override
  void initState() {
    _initializeAuthState();
    super.initState();
  }
  void _initializeAuthState (){
    FirebaseAuth.instance.authStateChanges().listen( (user) async{
      if(!mounted){
        return;
      }
      setState(() {
        _currentUser =user;
      });
      if (user !=null){
        final userDoc =await FirebaseFirestore.instance.collection("users").doc(user.uid).get( );
        if(!mounted){
          return;
        }if(userDoc.exists){
          setState(() {
            _userRole=userDoc['role'];
          });
        }
      }


    },
    );
  }


  @override
  Widget build(BuildContext context) {

      if (_currentUser==null){

        return LoginScreen();
      }
      if(_userRole==null)
      {
        return Scaffold(
          body: Center(child: SpinKitSquareCircle(
            itemBuilder: (BuildContext context, int index) {
              return DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(50),
                  color: Color(0xff3E88E4)
                ),
              );
            },
          )),
        );
      }
          return _userRole =="Admin"? AdminHomeScreen ():UserAppFirstScreen();


  }
}
