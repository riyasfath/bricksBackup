import 'package:bricksnmix/Controller/profile_controller/ProfileController.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AgentCodeScreen extends StatefulWidget {
  const AgentCodeScreen({super.key});

  @override
  State<AgentCodeScreen> createState() => _AgentCodeScreenState();
}

class _AgentCodeScreenState extends State<AgentCodeScreen> {
  final TextEditingController _controller = TextEditingController();
  final ProfileController profileController = Get.put(ProfileController());
  final GlobalKey<FormState> anFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.pureWhite,
      appBar: AppBar(
        title: const Text(
          "Agent Code",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Appcolors.black,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Appcolors.black,
          ),
          onPressed: () {
            Get.back();
          },
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 30,
          top: 80,
          right: 30,
          bottom: 0,
        ),
        child: Form(
          key: anFormKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 150),
              const Text(
                "Agent Code",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Appcolors.black,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              SizedBox(
                width: double.infinity,
                height: 40,
                child: TextFormField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    hintText: "Agent Code",
                    hintStyle:
                        TextStyle(fontSize: 13, color: Appcolors.textGrey),
                    errorStyle: TextStyle(height: 0.2),
                    filled: true,
                    fillColor: Appcolors.pureWhite,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(10),
                      ),
                      borderSide: BorderSide(color: Appcolors.textcolor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(10),
                      ),
                      borderSide: BorderSide(color: Appcolors.green, width: 2),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Required';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 40,
                child: Obx(
                  () => ElevatedButton(
                    onPressed: () async {
                      if (anFormKey.currentState!.validate()) {
                        profileController.addAgentCode(
                          _controller.text,
                          context,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Appcolors.forestGreen,
                      foregroundColor: Appcolors.pureWhite,
                      minimumSize: const Size(100, 30),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: profileController.isAgentLoading.isTrue
                        ? const CircularProgressIndicator()
                        : const Text(
                            'Submit',
                            style: TextStyle(
                              fontSize: 15,
                              color: Appcolors.pureWhite,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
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
