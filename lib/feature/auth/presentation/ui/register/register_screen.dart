import 'package:bookia/core/theme/app_colors.dart';
import 'package:bookia/core/widgets/custom_app_bar.dart';
import 'package:bookia/core/widgets/custom_button.dart';
import 'package:bookia/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 29),
              Text(
                "Hello! Register to get\nstarted",
                style: TextStyle(
                  color: AppColors.darkGrey,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 32),
              CustomTextField(hintText: "Username"),
              SizedBox(height: 15),
              CustomTextField(hintText: "Email"),
              SizedBox(height: 12),
              CustomTextField(hintText: "Password", isPassword: true),
              SizedBox(height: 12),
              CustomTextField(hintText: "Confirm Password", isPassword: true),
              SizedBox(height: 34),

              CustomButton(title: "Register"),

              SizedBox(height: 230),
              Align(
                alignment: Alignment.bottomCenter,
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "Already have an account?",
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColors.darkGrey,
                        ),
                      ),
                      TextSpan(
                        text: " Login Now",
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
