// login text ------------------------------------
// RichText(
//                         text: const TextSpan(
//                           text: "Email Id ",
//                           style: TextStyle(
//                             fontSize: 16,
//                             color: Appcolors.pureWhite,
//                             fontWeight: FontWeight.w400,
//                           ),
//                           children: [
//                             TextSpan(
//                               text: "*",
//                               style: TextStyle(
//                                 color: Appcolors.red,
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),



// ------------------------------------------------------------------
// Align(
//                         alignment: Alignment.bottomCenter,
//                         child: RichText(
//                           text: TextSpan(
//                             text: "click here ",
//                             style: const TextStyle(
//                               fontSize: 16,
//                               color: Appcolors.yellowOrange,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             recognizer: TapGestureRecognizer()
//                               ..onTap = () {
//                                 Get.to(() => const EmailScreen());
//                               },
//                             children: const [
//                               TextSpan(
//                                 text: " to login with otp",
//                                 style: TextStyle(
//                                   color: Appcolors.pureWhite,
//                                   fontSize: 15,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),