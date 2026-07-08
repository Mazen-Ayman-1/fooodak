import 'package:flutter/material.dart';
import 'package:fooodak/cores/style/colors.dart';
import 'package:fooodak/feature/login_reg/login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsApp.mainColor,
      body: Expanded(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(child: Image.asset('assets/4780045 1.png')),
              const SizedBox(height: 30,),
              const Text('Help your path to health \n goals with happiness',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.white),),
              const SizedBox(height: 50,),
              ElevatedButton(onPressed: (){
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              }, child: const Text('Get Started'),style: ElevatedButton.styleFrom(backgroundColor: ColorsApp.buttonColor,foregroundColor: Colors.white,minimumSize: const Size(400, 50)),)
            ]
        ),
      )
    );
  }
}
