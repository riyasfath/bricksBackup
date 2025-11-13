import 'package:bricksnmix/Screens/auth/forgot_password/email.dart';
import 'package:bricksnmix/Screens/auth/user_auth/sign_up/Create_Profile.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PasswordLoginForm extends StatefulWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final GlobalKey<FormState> formKey;
  final RxBool loading;
  final Function(String, String, BuildContext) onLogin;

  const PasswordLoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.formKey,
    required this.loading,
    required this.onLogin,
  });

  @override
  _PasswordLoginFormState createState() => _PasswordLoginFormState();
}

class _PasswordLoginFormState extends State<PasswordLoginForm> {
  bool passwordVisible = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 40,
          child: TextFormField(
            obscureText: false,
            controller: widget.emailController,
            validator: (value) =>
                value == null || value.isEmpty ? 'required' : null,
            decoration: const InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(vertical: 16.0, horizontal: 10.0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.white,
              hintText: "Email ID",
              errorStyle: TextStyle(height: 0.1),
              hintStyle: TextStyle(fontSize: 13, color: Colors.black),
            ),
          ),
        ),
        const SizedBox(height: 40),
        SizedBox(
          width: double.infinity,
          height: 40,
          child: TextFormField(
            obscureText: passwordVisible,
            controller: widget.passwordController,
            validator: (value) =>
                value == null || value.isEmpty ? 'required' : null,
            decoration: InputDecoration(
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 16.0, horizontal: 10.0),
              filled: true,
              fillColor: Colors.white,
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                borderSide: BorderSide.none,
              ),
              hintText: "Password",
              errorStyle: const TextStyle(height: 0.1),
              hintStyle: const TextStyle(fontSize: 13, color: Colors.black),
              suffixIcon: IconButton(
                icon: Icon(
                    passwordVisible ? Icons.visibility_off : Icons.visibility),
                onPressed: () {
                  setState(() {
                    passwordVisible = !passwordVisible;
                  });
                },
              ),
            ),
            keyboardType: TextInputType.visiblePassword,
            textInputAction: TextInputAction.done,
          ),
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.topRight,
          child: InkWell(
            onTap: () {
              Get.to(() => const EmailScreenSection());
            },
            child: const Text(
              "Forgot Password?",
              style: TextStyle(
                  fontSize: 14,
                  color: Appcolors.yellowOrange,
                  fontWeight: FontWeight.w400),
            ),
          ),
        ),
        const SizedBox(height: 30),
        Stack(
          children: [
            Align(
              alignment: FractionalOffset.center,
              child: SizedBox(
                width: double.infinity,
                height: 40,
                child: Obx(
                  () => ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Appcolors.yellowOrange,
                      foregroundColor: Appcolors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: widget.loading.isTrue
                        ? null
                        : () {
                            if (widget.formKey.currentState!.validate()) {
                              widget.onLogin(
                                widget.emailController.text,
                                widget.passwordController.text,
                                context,
                              );
                            }
                          },
                    child: widget.loading.isTrue
                        ? const CircularProgressIndicator()
                        : const Text(
                            'SIGN IN',
                            style: TextStyle(
                                fontSize: 15,
                                color: Colors.black,
                                fontWeight: FontWeight.w600),
                          ),
                  ),
                ),
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Don't Have an account?",
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Appcolors.white),
            ),
            TextButton(
              onPressed: () {
                Get.to(() => const CreateProfile());
              },
              child: const Text(
                "Register Now",
                style: TextStyle(
                    color: Appcolors.yellowOrange,
                    fontSize: 14,
                    fontWeight: FontWeight.w400),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
