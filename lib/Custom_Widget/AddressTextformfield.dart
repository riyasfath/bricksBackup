import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Widget AddressTextFormField({
  required TextEditingController controller,
  required String hintText,
  required String? Function(String?) validator,
  TextInputType? keyboardType, // Add keyboardType for different inputs
  List<TextInputFormatter>?
      inputFormatters, // Add inputFormatters for restricting input
  double borderWidth = 2.0,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: keyboardType, // Assign keyboardType
        inputFormatters: inputFormatters, // Assign inputFormatters

        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.0),
            borderSide: const BorderSide(
                color: Appcolors.grey), // Set border color to grey
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.0),
            borderSide: BorderSide(
                color: Appcolors.forestGreen,
                width: borderWidth), // Focused border color green
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.0),
            borderSide: const BorderSide(
                color: Appcolors.grey), // Enabled border color grey
          ),
          hintText: hintText,
          hintStyle: const TextStyle(fontSize: 13),
          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        ),
      ),
      const SizedBox(height: 5), // Space between field and error message
    ],
  );
}
