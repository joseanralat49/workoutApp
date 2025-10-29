
import 'package:app_3/features/auth/presentation/widgets/mi_textfield.dart';
import 'package:app_3/features/auth/presentation/widgets/my_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';
import '../cubits/auth_cubit.dart';

class RegisterPage extends StatefulWidget {
  final void Function()? togglePages;
  const RegisterPage({super.key, required this.togglePages});

  @override
  State<RegisterPage> createState() => _RegisterPage();
}
class _RegisterPage extends State<RegisterPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  void register() {
    final name = nameController.text;
    final email = emailController.text;
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;
    final authCubit = context.read<AuthCubit>();

    if (name.isNotEmpty && email.isNotEmpty && password.isNotEmpty && confirmPassword.isNotEmpty) {


    if (password == confirmPassword) {
      authCubit.register(name, email, password);
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content:
              Text('Passwords do not match'),),);
    }
  }else{
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
          Text('Fill all of the fields!'),),);
    }
  }


  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 4.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.fitness_center, size: 100),
            const SizedBox(height: 20),
            const Text("Let's get started!", style: TextStyle(fontSize: 25)),
            const SizedBox(height: 50),
            MyTextField(controller: nameController, hintText: 'Name', obscureText: false),
            MyTextField(controller: emailController, hintText: 'Email', obscureText: false),
            MyTextField(controller: passwordController, hintText: 'Password', obscureText: true),
            MyTextField(controller: confirmPasswordController, hintText: 'Confirm Password', obscureText: true),
            MyButton(onTap: register, text: 'Sign Up'),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text('Already have an Account? '),
                GestureDetector(
                  onTap: widget.togglePages,
                  child: const Text('Log In  ', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
