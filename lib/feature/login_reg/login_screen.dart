import 'package:flutter/material.dart';
import 'package:fooodak/cores/style/colors.dart';
import 'package:fooodak/cores/style/gradients.dart';
import 'package:fooodak/cores/style/text_style.dart';
import 'package:fooodak/cores/validator/validation.dart';
import 'package:fooodak/cores/widget/text_fielddd.dart';
import 'package:fooodak/feature/login_reg/register_screen.dart';
import 'package:fooodak/feature/home/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsApp.mainColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 100),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                            margin: const EdgeInsets.all(8),
                            child: const Text(
                              'Login',
                              style: AppTextStyles.font20BoldButtonColor,
                            ))
                      ]),
                  const SizedBox(height: 10),
                  TextFielddd(
                    hintText: 'Email',
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: const Icon(Icons.email, color: ColorsApp.buttonColor),
                    validator: AppValidation.validateEmail,
                  ),
                  const SizedBox(height: 10),
                  TextFielddd(
                    hintText: 'Password',
                    controller: _passwordController,
                    isPassword: true,
                    prefixIcon: const Icon(Icons.lock, color: ColorsApp.buttonColor),
                    validator: AppValidation.validatePassword,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const HomeScreen()),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorsApp.buttonColor,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Login', style: AppTextStyles.font16BoldWhite),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const RegisterScreen()),
                      );
                    },
                    child: const Text(
                      'Don\'t have an account? Register',
                      style: AppTextStyles.font14RegularTextFieldColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          height: 1,
                          decoration: BoxDecoration(
                            gradient: AppGradients.dividerGradientLeft,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          'Or continue with',
                          style: AppTextStyles.font14MediumButtonColor,
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 1,
                          decoration: BoxDecoration(
                            gradient: AppGradients.dividerGradientRight,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        margin: const EdgeInsets.all(0),
                        child: const Icon(Icons.g_mobiledata, color: ColorsApp.textFieldColor,size: 40,),
                      ),

                      Container(
                        margin: const EdgeInsets.all(8),
                        child: const Icon(Icons.apple, color: ColorsApp.textFieldColor),
                      ),
                      Container(
                        margin: const EdgeInsets.all(8),
                        child: const Icon(Icons.facebook, color: ColorsApp.textFieldColor),
                      ),
                    ]
                  )
                ]),
          ),
        ),
      ),
    );
  }
}
