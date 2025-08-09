import 'package:flutter/material.dart';

class UiHelper {
  static CustomTextButton({
    required String text,
    required VoidCallback callback,
  }) {
    return TextButton(
      onPressed: () {
        callback();
      },
      child: Text(
        text,
        style: TextStyle(fontSize: 12, color: Color(0xFF3797EF)),
      ),
    );
  }

  static Widget customTextField({
    required TextEditingController controller,
    required String text,
    required bool toHide,
  }) {
    return Container(
      height: 50,
      width: 343,
      decoration: BoxDecoration(
        color: const Color(0xff121212),
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.white24),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 15),
        child: TextField(
          controller: controller,
          obscureText: toHide,
          decoration: InputDecoration(
            hintText: text,
            hintStyle: TextStyle(fontSize: 14, color: Colors.white),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  static Widget customTextFieldWithType({
    required TextEditingController controller,
    required String text,
    required bool toHide,
    required TextInputType textInputType,
  }) {
    return Container(
      height: 44,
      width: 343,
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        border: Border.all(color: const Color(0xFFFFFFFF)), // fixed hex
        borderRadius: BorderRadius.circular(5),
      ),
      child: TextField(
        controller: controller,
        obscureText: toHide,
        keyboardType: textInputType,
        decoration: InputDecoration(
          hintText: text,
          hintStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.normal,
            color: Color(0xFFFFFFFF), // fixed hex
          ),
        ),
      ),
    );
  }
  static Widget customImage({required String imgurl, required int width, required int height}) {
    return Image.asset("assets/images/$imgurl");
  }
  static CustomButton({
    required VoidCallback callback,
    required String buttomname
}){
    return SizedBox(
      height: 45,
      width: 343,
      child: ElevatedButton(onPressed: (){
        callback();
      },style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF3797EF),shape: RoundedRectangleBorder( borderRadius: BorderRadius.circular(5)
      )), child: Center(child: Text(buttomname,style: TextStyle(fontSize: 14,color: Colors.white,),))),
    );
  }
}
