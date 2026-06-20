import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shopping_app_new/services/auth_service.dart';
import 'package:shopping_app_new/view/role_based_login/Admin/screens/admin_home_screen.dart';
import 'package:shopping_app_new/view/role_based_login/User/user_app_first_screen.dart';
import 'package:shopping_app_new/view/role_based_login/signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthService _authService =AuthService();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isAper = true;
  bool isLoading= false;

  _login ()async{
    setState(() {
      isLoading= true;
    });

    String? result =await  _authService.login(email: emailController.text, password: passwordController.text);

    setState(() {
      isLoading= false;
    });



    if (result =="Admin"){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Successfuly ,Hi Admin ")),
      );
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => AdminHomeScreen(),));
    }else if (result =="User"){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Successfuly ,Hi User")),
      );
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>UserAppFirstScreen(),));
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Failed , try again $result")),
      );
    }


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset("assets/image1.gif"),
                SizedBox(height: 10),
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    label: Text("Email"),
                    border: OutlineInputBorder(),
                  ),
                ),
            
                SizedBox(height: 15),
                TextField(
                  obscureText: isAper,
                  controller: passwordController,
                  decoration: InputDecoration(
                    suffixIcon: IconButton(onPressed: (){
                      setState(() {
                        isAper =!isAper ;
                      });
                    }, icon: isAper ? Icon(Icons.remove_red_eye):Icon(Icons.visibility_off)),
                    label: Text("Password"),
                    border: OutlineInputBorder(),
                  ),
                ),
            
                SizedBox(height: 30),
                SizedBox(
                  height: 45,
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all<Color>(
                        Color(0xff0857A0),
                      ),
                    ),
                    onPressed: _login                   ,
                    child:  !isLoading! ? Text(
                      "Login",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ):CircularProgressIndicator(
                      padding: EdgeInsets.all(8),
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 6),
                Row(
                  mainAxisAlignment: .end,
                  children: [
                    Text("Don't have an acount?", style: TextStyle(fontSize: 15)),
                    SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => SignUpScreen()),
                        );
                      },
                      child: Text(
                        "Signup",
                        style: TextStyle(
                          color: Color(0xff0857A0),
            
                          fontSize: 15,
                          fontWeight: .bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
