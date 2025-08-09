import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled1/Screens/Signup/signupscreen.dart';
import 'package:untitled1/widgets/uihelper.dart';

class Loginscreen extends StatelessWidget {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.customImage(imgurl: "logo(3).png", width: 10,height: 20),
            SizedBox(height: 20),
            UiHelper.customTextField(
              controller: emailController,
              text: "Email",
              toHide: false,
            ),
            SizedBox(height: 15),
            UiHelper.customTextField(
              controller: passwordController,
              text: "Password",
              toHide: true,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsets.only(right: 20),
                  child: UiHelper.CustomTextButton(
                    text: "Forgot password?",
                    callback: () {},
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            UiHelper.CustomButton(callback: () {}, buttomname: "Log In"),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.facebook_sharp, color: Colors.blue),
                const SizedBox(width: 8),
                UiHelper.CustomTextButton(
                  text: "Login in with Facebook",
                  callback: () {},
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              "OR",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account?",
                  style: TextStyle(fontSize: 15,color: Colors.white,),),

                UiHelper.CustomTextButton(text: "Sign Up", callback: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>signupscreen()));
                })
              ],
            ),

          ],
        ),
      ),
    );
  }
}
