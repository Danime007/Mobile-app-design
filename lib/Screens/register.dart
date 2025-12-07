import 'package:flutter/material.dart';
import 'package:csc_313/Screens/login_screen.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlueAccent,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 30),

              Center(
                //
                child: Image.asset(
                  "assets/images/register.jpeg",
                  width: 250,
                  height: 130,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 3),

              // TITLE
              Center(
                child: const Text(
                  "Manga World",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),


              const SizedBox(height: 30),

              // SIGN UP HEADER
              Center(
                child: const Text(
                  "Register with us",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 3),

              const Text(
                "Name",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),

              // NAME FIELD
              _inputField("Username"),

              const SizedBox(height: 7),

              const Text(
                "Email",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),

              _inputField("Email"),

              const SizedBox(height: 7),

              const Text(
                "Password",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),

              // PASSWORD
              _inputField("Enter password", obscure: true),

              const SizedBox(height: 20),

              // CONTINUE BUTTON
              Center(
                child: SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightGreen,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text("Register"),
                  ),
                ),
              ),


              const SizedBox(height: 10),

              const Center(
                  child: Text(
                      "OR", style:
                  TextStyle(fontSize: 14)
                  )
              ),

              const SizedBox(height: 10),

              Center(child: const Text("Registered before ?")),

              const SizedBox(height: 7),

              Center(
                child: InkWell(
                  onTap: (){
                    Navigator.push(
                      context, MaterialPageRoute(
                        builder: (context) => Login()
                    ),);
                  },
                  child: Text(
                    "Login here",
                    style: TextStyle(
                      color: Colors.yellowAccent,
                      fontSize: 25,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // CUSTOM INPUT FIELD
  Widget _inputField(String hint, {bool obscure = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey),
      ),
      child: TextField(
        obscureText: obscure,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
        ),
      ),
    );
  }
}