import 'package:bookia/core/theme/app_colors.dart';
import 'package:bookia/core/widgets/custom_app_bar.dart';
import 'package:bookia/core/widgets/custom_button.dart';
import 'package:bookia/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                "Welcome back! Glad\nto see you, Again!",
                style: TextStyle(
                  color: AppColors.darkGrey,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 32),
              CustomTextField(hintText: "Enter Your Email..."),
              SizedBox(height: 15),
              CustomTextField(
                hintText: "Enetr Your Password...",
                isPassword: true,
              ),
              SizedBox(height: 13),
              Align(
                alignment: AlignmentGeometry.centerRight,
                child: Text(
                  "Forget Password",
                  style: TextStyle(color: AppColors.darkGrey),
                ),
              ),
              SizedBox(height: 30),
              CustomButton(title: "Login"),
              SizedBox(height: 34),
              Row(
                children: [
                  Expanded(
                    child: Divider(color: AppColors.darkGray, endIndent: 14),
                  ),
                  Text(
                    "Or Login With",
                    style: TextStyle(color: AppColors.darkGray),
                  ),
                  Expanded(
                    child: Divider(color: AppColors.darkGray, indent: 14),
                  ),
                ],
              ),
              SizedBox(height: 21),
              Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: Container(
                      width: 70,
                      height: 60,
                      padding: EdgeInsets.symmetric(vertical: 15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.grey),
                      ),
                      child: SvgPicture.asset("assets/icons/facebook.svg"),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.grey),
                      ),
                      child: SvgPicture.asset("assets/icons/google.svg"),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.grey),
                      ),
                      child: SvgPicture.asset("assets/icons/apple.svg"),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 230),
              Align(
                alignment: Alignment.bottomCenter,
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "Don’t have an account?",
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColors.darkGrey,
                        ),
                      ),
                      TextSpan(
                        text: " Register Now!",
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
