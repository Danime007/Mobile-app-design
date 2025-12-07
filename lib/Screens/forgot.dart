import 'package:flutter/material.dart';
import 'package:csc_313/Screens/login_screen.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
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
              const SizedBox(height: 90),

              // TOP IMAGE
              Center(
                child: Image.asset(
                  "assets/images/forget.jpeg",
                  width: 250,
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 10),

              // TITLE
              const Center(
                child: Text(
                  "Forgot your password",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 10),

              const Center(
                child: Text(
                  "Let us help you",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Email",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 5,),

              // NAME FIELD
              _inputField("Email"),

              const SizedBox(height: 20),


              // CONTINUE BUTTON
              Center(
                child: SizedBox(
                  width: 200,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightGreen,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text("Continue"),
                  ),
                ),
              ),


              const SizedBox(height: 20),

              Center(
                child: Text(
                  "Try another way?",
                  style: TextStyle(
                    color: Colors.yellowAccent,
                    fontSize: 20,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              const Center(
                child: Text(
                  "OR",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Center(
                child: InkWell(
                  onTap: (){
                    Navigator.push(
                      context, MaterialPageRoute(
                        builder: (context) => Login()
                    ),);
                  },
                  child: Text(
                    "Return to Login page",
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
        border: Border.all(color: Colors.grey, width: 2),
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