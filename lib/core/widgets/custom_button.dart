import 'package:bookia/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final Color? buttonColor;
  final void Function()? onTap;
  const CustomButton({super.key, required this.title, this.buttonColor, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 20),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: buttonColor ?? AppColors.primary,
        ),
        child: Text(
          title,
          style: TextStyle(
            color: buttonColor == null ? Colors.white : Colors.black,
            fontWeight: FontWeight.w400,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
