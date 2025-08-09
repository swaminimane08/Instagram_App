import 'package:flutter/material.dart';
import 'package:untitled1/Screens/Login/Loginscreen.dart';
import 'package:untitled1/widgets/uihelper.dart';

class signupscreen extends StatelessWidget {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.customImage(imgurl: "logo(3).png", width: 1000, height: 20),
            SizedBox(height: 30),
            UiHelper.customTextField(
              controller: emailController,
              text: "Email",
              toHide: false,
            ),
            SizedBox(height: 10),
            UiHelper.customTextField(
              controller: passwordController,
              text: "password",
              toHide: true,
            ),
            SizedBox(height: 10),
            UiHelper.customTextField(
              controller: usernameController,
              text: "Username",
              toHide: false,
            ),
            SizedBox(height: 30),
            UiHelper.CustomButton(callback: () {}, buttomname: "Sign Up"),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an Account?",
                  style: TextStyle(color: Colors.grey, fontSize: 15),
                ),
                UiHelper.CustomTextButton(
                  text: "Sign In",
                  callback: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Loginscreen()),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
