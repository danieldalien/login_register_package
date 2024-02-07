import 'package:flutter/material.dart';

class MySnackBar{

  static void showCustomErrorSnackBar({required BuildContext context, required String message}){
    final snackBar = SnackBar(
      content: Row(
        children: [
          const Icon(Icons.error , color: Colors.white,),
          Expanded(child:Text(message , style: const TextStyle(color: Colors.white), textAlign: TextAlign.center,),),
        ],
      ),
      duration: const Duration(seconds: 3),
      backgroundColor: const Color.fromRGBO(255, 51, 51, 1),
      showCloseIcon: true,

    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}