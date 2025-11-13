import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';

class ColoredButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool loading;
  final GlobalKey<FormState>? formKey; // Add form key

  const ColoredButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.loading = false,
    this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // onTap: () {
      //   onPressed();
      // },
      onTap: loading
          ? null
          : () {
              if (formKey == null || formKey!.currentState!.validate()) {
                onPressed();
              }
            },
      child: Container(
        height: 40,
        width: double.infinity,
        decoration: BoxDecoration(
          color: loading ? Appcolors.white : Appcolors.yellowOrange,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(  
          child: loading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : Text(
                  text,
                  style: const TextStyle(
                    color: Appcolors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ),
    );
  }
}
