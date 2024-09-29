import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';

Widget AddressTextFormField({
  required TextEditingController controller,
  required String hintText,
  required String? Function(String?) validator,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TextFormField(
        controller: controller,
        validator: validator,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5.0),
            borderSide: BorderSide(color: Appcolors.grey), // Set border color to grey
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
