import 'package:app_3/features/auth/presentation/pages/login_page.dart';
import 'package:app_3/features/auth/presentation/pages/register_page.dart';
import 'package:flutter/material.dart';

class Login0rRegister extends StatefulWidget {
  const Login0rRegister({super.key});

  @override
  State<Login0rRegister> createState() => _LoginOrRegisterState();
}

class _LoginOrRegisterState extends State<Login0rRegister> {

  bool showLoginPage = true;

  void togglePages(){
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }
  @override
  Widget build(BuildContext context) {
    if(showLoginPage){
      return LoginPage(
        togglePages: togglePages,
      );
    }else{
      return RegisterPage(
        togglePages: togglePages,
      );
    }

  }
}
