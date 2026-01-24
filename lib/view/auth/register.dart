import 'package:eyes/control/auth/cubit.dart';
import 'package:eyes/control/auth/states.dart';
import 'package:eyes/utils/colors.dart';
import 'package:eyes/utils/const/images.dart';
import 'package:eyes/view/HomeScreen/homeScreen.dart';
import 'package:eyes/view/auth/Login.dart';
import 'package:eyes/view/reusedWidgets/startButton.dart';
import 'package:eyes/view/reusedWidgets/text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController nameController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    nameController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthCubit>();

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is LodingAuthState) {
            print(state);
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => Center(child: CircularProgressIndicator()),
            );
          }

          if (state is SuccessAuthState) {
            Navigator.pop(context);
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: Text(
                  'Account Created Successfully',
                  style: TextStyle(fontFamily: 'mainfont', fontSize: 18),
                ),
              ),
            );

            Future.delayed(Duration(milliseconds: 1000), () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HomeScreen()),
              );
            });
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Center(
                      child: Image.asset(Images.logo1, height: 200, width: 200),
                    ),
                    Text(
                      'Register Now',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'mainfont',
                      ),
                    ),
                    const SizedBox(height: 20),

                    MyTextField(
                      fieldName: ' Full Name',
                      myController: nameController,
                    ),
                    const SizedBox(height: 20),
                    MyTextField(
                      fieldName: ' Email',
                      myController: emailController,
                    ),
                    const SizedBox(height: 20),
                    MyTextField(
                      fieldName: ' Password',
                      myController: passwordController,
                    ),

                    const SizedBox(height: 50),
                    MainButton(
                      text: 'Register Now',
                      buttonwidth: MediaQuery.of(context).size.width * 0.7,
                      onpressed: () {
                        authCubit.createUsre(
                          emailController.text.trim(),
                          passwordController.text.trim(),
                        );
                        emailController.clear();
                        passwordController.clear();
                        nameController.clear();
                      },
                    ),

                    SizedBox(height: 20),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Already have an account?'),
                        SizedBox(width: 5),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => LoginScreen()),
                            );
                          },
                          child: Text(
                            'Login Now',
                            style: TextStyle(
                              color: AppColors.buttonColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
