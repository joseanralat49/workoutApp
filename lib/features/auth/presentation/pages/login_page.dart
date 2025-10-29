
import 'package:app_3/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:app_3/features/auth/presentation/widgets/mi_textfield.dart';
import 'package:app_3/features/auth/presentation/widgets/my_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

class LoginPage extends StatefulWidget {
  final void Function()? togglePages;
  const LoginPage({super.key, required this.togglePages});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();


  void login (){
    final String email = emailController.text;
    final String password = passwordController.text;
    final authCubit = context.read<AuthCubit>();

    if(email.isNotEmpty && password.isNotEmpty){
      authCubit.login(email, password);
    } else{
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content:
        Text(
            'Fill all of the fields!'),),);
  }}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 4.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.fitness_center,size: 100,),
            SizedBox(height: 20,),
            Text('Workout Logger',style: TextStyle(fontSize: 25),),
            SizedBox(height: 50,),
            MyTextField(
                controller: emailController,
                hintText: 'Email',
                obscureText: false),
            MyTextField(
                controller: passwordController,
                hintText: 'Password',
                obscureText: true),
            MyButton(
                onTap: login,
                text: 'LogIn'),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('Dont have an Account? '),
                GestureDetector(
                    onTap: widget.togglePages,
                    child: Text('Register Now ',style: TextStyle(fontWeight: FontWeight.bold),)),
              ],
            ),

          ],
        ),
      ),
    );
  }
}
