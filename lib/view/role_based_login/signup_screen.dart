import 'package:flutter/material.dart';
import 'package:shopping_app_new/services/auth_service.dart';
import 'package:shopping_app_new/view/role_based_login/login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  String selectedRole = "User";

  bool?isLoading =false ;

  bool isAper =true ;

  final AuthService _authService = AuthService();
  void _signup() async {
    setState(() {
      isLoading=true;
    });

    String? result = await _authService.signup(
      name: nameController.text,
      email: emailController.text,
      password: passwordController.text,
      role: selectedRole,
    );

    if (result == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Signup Successfuly , go to login")),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Signup Failed , try again $result")),
      );
    }


    setState(() {
      isLoading =false  ;
    });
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
                Image.asset("assets/image2.gif"),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    label: Text("Name"),
                    border: OutlineInputBorder(),
                  ),
                ),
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
                SizedBox(height: 15),
                SizedBox(
                  child: DropdownButtonFormField(
                    initialValue: selectedRole,
                    decoration: InputDecoration(
                      labelText: "Role",
                      border: OutlineInputBorder(),
                    ),
                    items: ["Admin", "User"].map((role) {
                      return DropdownMenuItem(value: role, child: Text(role));
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedRole = newValue!;
                      });
                    },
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
                    onPressed: _signup,
                    child:!isLoading! ? Text(
                      "Signup",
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
                    Text(
                      "Already have an acount?",
                      style: TextStyle(fontSize: 15),
                    ),
                    SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => LoginScreen()),
                        );
                      },
                      child: Text(
                        "login",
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
