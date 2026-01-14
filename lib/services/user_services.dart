import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/domain/loginModel.dart';
import 'package:bricksnmix/domain/simpleProfileModel.dart';
import 'package:bricksnmix/domain/userModel.dart';
import 'package:bricksnmix/services/auth_storage.dart';
import 'package:bricksnmix/utils/config.dart';
import 'package:bricksnmix/utils/constants.dart';
import 'package:bricksnmix/utils/helpers.dart';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio;

class UserService {
  static String SERVER_URL = ApiConfig.baseUrl;

  static Future<UserSignInResponse?> userSignIn(
    String pEmailId,
    String pPassword,
    context,
    AccessController accessController,
  ) async {
    try {
      final dioInstance = dio.Dio();
      final dio.Response response;

      var data = {
        'username': pEmailId,
        'password': pPassword,
      };

      final sessionId = await getStoredSessionId();

      if (sessionId == null) {
        response = await dioInstance.post(
          ApiConstants.userSignInEndpoint,
          data: data,
        );
      } else {
        final options = Options(
          headers: {
            'Cookie': 'sessionid=$sessionId',
          },
        );
        response = await dioInstance.post(
          ApiConstants.userSignInEndpoint,
          options: options,
          data: data,
        );
      }

      if (response.statusCode == 200) {
        final data = response.data['Data'];
        final String accessToken = data['access'];
        final String username = data['user_name'];
        final String userType = data['user_type'];
        final int cartCount = data['total_items'];
        bool isProfileCompleted = data['is_profile_completed'];

        await storeToken(accessToken);
        await storeProfileCompletedStatus(isProfileCompleted);
        await storeLoginStatus(true);
        await accessController.getProfileCompletionStatus();
        await accessController.isLogin();

        return UserSignInResponse(
          username: username,
          accessToken: accessToken,
          userType: userType,
          cartCount: cartCount,
        );
      } else {
        return null;
      }
    } on DioException {
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<String?> customerSignup(
    String pUsername,
    String pEmail,
    String pPassword,
    String pConfirmPassword,
  ) async {
    final dio = Dio();
    try {
      var data = {
        'username': pUsername,
        'email': pEmail,
        'password': pPassword,
        'confirm_password': pConfirmPassword,
      };

      final response = await dio.post(
        ApiConstants.customerSignupEndpoint,
        data: data,
      );

      if (response.statusCode == 201) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> sellerSignup(
    String pUsername,
    String pEmail,
    String pPassword,
    String pConfirmPassword,
  ) async {
    final dio = Dio();
    try {
      var data = {
        'username': pUsername,
        'email': pEmail,
        'password': pPassword,
        'confirm_password': pConfirmPassword,
      };

      final response = await dio.post(
        ApiConstants.sellerSignupEndpoint,
        data: data,
      );

      if (response.statusCode == 201) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<List<UserModel>> getUserProfile() async {
    final dio = Dio();

    final token = await getToken();

    if (token == null) {
      print('No token found');
      return [];
    }

    final options = Options(
      headers: {
        'Authorization': 'JWT $token',
      },
    );

    final response = await dio.get(
      ApiConstants.userProfileEndpoint,
      options: options,
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> userProfileJson = jsonData["Data"];

      if (jsonData["Status"] == "1") {
        userProfileJson = jsonData["Data"];
        List<UserModel> userList =
            userProfileJson.map((json) => UserModel.fromJson(json)).toList();

        return userList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load User Profile');
    }
  }

  static Future<String?> editUserProfile(
    String pFirstname,
    String pLastname,
    String pMobileNumber,
    String pAddress,
    String pState,
    String pCountry,
    String pCity,
    String pPincode,
  ) async {
    final dio = Dio();

    try {
      final token = await getToken();

      if (token == null) {
        print('No token found');
        return null;
      }

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      var data = {
        'first_name': pFirstname,
        'last_name': pLastname,
        'mobile_number': pMobileNumber,
        'address': pAddress,
        'city': pCity,
        'post_code': pPincode,
        'country': pCountry,
        'state': pState,
      };

      final response = await dio.patch(
        ApiConstants.userProfileEndpoint,
        options: options,
        data: data,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> logout() async {
    final dio = Dio();
    try {
      final token = await getToken();

      if (token == null) {
        print('No token found');
        return null;
      }

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      final response = await dio.post(
        ApiConstants.logoutEndpoint,
        options: options,
      );

      if (response.statusCode == 200) {
        deleteToken();
        storeLoginStatus(false);
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> temporaryUserRegister(
    String pEmail,
    String pPhoneNumber,
  ) async {
    print("email ==> $pEmail");
    print("phone => $pPhoneNumber");
    final dio = Dio();

    final sessionId = await getStoredSessionId();

    print("sessionid sessin00 => $sessionId");

    if (sessionId == null) {
      print("No session id found for this user");
      return null;
    }

    final options = Options(
      headers: {
        'Cookie': 'sessionid=$sessionId',
      },
    );

    try {
      var data = {
        'email': pEmail,
        'mobile_number': pPhoneNumber,
      };

      final response = await dio.post(
        ApiConstants.firstNameCreateEndpoint,
        options: options,
        data: data,
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<List<SimpleProfileModel>> getUserSimpleProfile(
    AccessController accessController,
  ) async {
    final dioInstance = dio.Dio();
    final dio.Response response;

    final token = await getToken();

    if (token == null) {
      print('No token foundd');
      return [];
    }

    final options = Options(
      headers: {
        'Authorization': 'JWT $token',
      },
    );

    response = await dioInstance.get(
      ApiConstants.userSimpleProfileEndpoint,
      options: options,
    );

    // if (accessController.checkingIsLoggedIn.value) {
    //   final token = await getToken();

    //   print("----------- user token ==> $token");

    //   if (token == null) {
    //     print('No token foundd');
    //     return [];
    //   }

    //   final options = Options(
    //     headers: {
    //       'Authorization': 'JWT $token',
    //     },
    //   );

    //   response = await dioInstance.get(
    //     ApiConstants.userSimpleProfileEndpoint,
    //     options: options,
    //   );
    // } else {
    //   print("---------- user is not logged in ===>");
    //   final sessionId = await getStoredSessionId();
    //   print("session idd ==>");
    //   print(sessionId);
    //   if (sessionId == null) {
    //     print("No session id found for this user");
    //     return [];
    //   }

    //   final options = Options(
    //     headers: {
    //       'Cookie': 'sessionid=$sessionId',
    //     },
    //   );

    //   response = await dioInstance.get(
    //     ApiConstants.userSimpleProfileEndpoint,
    //     options: options,
    //   );
    // }

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> userSimpleProfileJson = jsonData["data"];

      if (jsonData["Status"] == "1") {
        userSimpleProfileJson = jsonData["data"];
        List<SimpleProfileModel> userList = userSimpleProfileJson
            .map((json) => SimpleProfileModel.fromJson(json))
            .toList();

        return userList;
      } else {
        throw Exception('Error: ${jsonData["message"]}');
      }
    } else {
      throw Exception('Failed to load Simple User Profile');
    }
  }

  static Future<String?> requestOtp(String pEmailId) async {
    final dio = Dio();
    try {
      var data = {'email': pEmailId};

      final response = await dio.post(
        ApiConstants.requestOtpEndpoint,
        data: data,
      );

      print("response.statusCode ${response.statusCode}");

      if (response.statusCode == 200) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> verifyOtp(
    String pEmailId,
    String pOtp,
  ) async {
    final dio = Dio();
    try {
      var data = {'email': pEmailId, 'otp': pOtp};

      final response = await dio.post(
        ApiConstants.verifyOtpEndpoint,
        data: data,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> changePassword(
    String pEmailId,
    String pOtp,
    String pNewPassword,
  ) async {
    final dio = Dio();
    try {
      var data = {
        'email': pEmailId,
        'otp': pOtp,
        'new_password': pNewPassword,
      };

      final response = await dio.post(
        ApiConstants.resetPasswordEndpoint,
        data: data,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> sendDeviceToken(
    String pEmailId,
    String pOtp,
    String pNewPassword,
  ) async {
    final dio = Dio();
    try {
      var data = {
        'email': pEmailId,
        'otp': pOtp,
        'new_password': pNewPassword,
      };

      final response = await dio.post(
        ApiConstants.resetPasswordEndpoint,
        data: data,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> addDeviceToken(String? token) async {
    final dio = Dio();
    try {
      var data = {'token': token};

      final response = await dio.post(
        ApiConstants.sendDeviceTokenEndpoint,
        data: data,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> completeSignup(
    // String pUsername,
    String pFirstname,
    String pLastname,
    String pEmail,
    String pPassword,
    String pConfirmPassword,
  ) async {
    final dio = Dio();
    try {
      var data = {
        // 'username': pUsername,
        'firstname': pFirstname,
        'lastname': pLastname,
        'email': pEmail,
        'password': pPassword,
        'confirm_password': pConfirmPassword,
      };

      final response = await dio.post(
        ApiConstants.customerSignupEndpoint,
        data: data,
      );

      if (response.statusCode == 201) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> createprofiledetail(
    String pcountry,
    String pState,
    String pCity,
    String pAddress,
    String pPincode,
  ) async {
    final dio = Dio();
    try {
      var data = {
        'country': pcountry,
        'state': pState,
        'city': pCity,
        'address': pAddress,
        'pincode': pPincode,
      };

      final response = await dio.post(
        ApiConstants.customerSignupEndpoint,
        data: data,
      );

      if (response.statusCode == 201) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }
  // ❌ DELETE THESE 2 OLD METHODS:
// static Future<String?> requestEmailLogin(String pEmailId)
// static Future<String?> sendOtpForLogin(String pEmailId, String pOtp, ...)

// ✅ ADD THESE 2 NEW METHODS (replace old ones):
  // ✅ FIXED: Phone numbers converted to email format for backend
  // ✅ METHOD 1: Send RAW identifier + type (Backend expects this)
// ✅ REPLACE THESE 2 METHODS ONLY - Keep everything else same

  static Future<String?> requestUnifiedOtpLogin(
      String identifier, String type) async {
    final dio = Dio();
    try {
      var data = {
        'identifier': identifier, // "+919496697204" or "test@gmail.com"
        'type': type, // "mobile" or "email"
        'for': 'customer'
      };

      print("🔄 Requesting OTP for $type: $identifier");
      print("📤 Payload: $data");

      final response = await dio.post(
        ApiConstants.requestEmailLoginEndpoint,
        data: data,
      );

      print("📥 Response: ${response.statusCode}");
      print("📥 Body: ${response.data}");

      if (response.statusCode == 200) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      print("❌ API ERROR: ${e.response?.data}");
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'Network error occurred';
    }
  }

  static Future<String?> verifyUnifiedOtpLogin(
    String identifier,
    String type,
    String pOtp,
    AccessController accessController,
    CartController cartController,
  ) async {
    final dio = Dio();
    try {
      var data = {'identifier': identifier, 'type': type, 'otp': pOtp};

      print("🔍 Verifying OTP: $data");

      final response = await dio.post(
        ApiConstants.otpVerifyEndpoint,
        data: data,
      );

      print("📥 Verify Response: ${response.statusCode}");
      print("📥 Verify Body: ${response.data}");

      if (response.statusCode == 200) {
        // ✅ FIXED: Safe type checking for ALL response formats
        Map<String, dynamic>? userData;

        dynamic responseData = response.data;

        // Handle String response (causing your crash)
        if (responseData is String) {
          print("⚠️  Response is String: $responseData");
          return 'Invalid response format';
        }

        // Handle Map response
        if (responseData is Map<String, dynamic>) {
          userData = responseData['Data'] as Map<String, dynamic>? ??
              responseData['data'] as Map<String, dynamic>? ??
              responseData;
        }

        if (userData != null && userData.isNotEmpty) {
          final String accessToken = userData['access'] ?? '';
          final String firstName = userData['first_name'] ??
              userData['user_name'] ??
              userData['name'] ??
              '';
          final bool isProfileCompleted =
              userData['is_profile_completed'] ?? false;
          final int cartCount = userData['total_items'] ?? 0;

          print("✅ LOGIN SUCCESS:");
          print("   Token: ${accessToken.substring(0, 20)}...");
          print("   Name: $firstName");

          await storeToken(accessToken);
          await storeProfileCompletedStatus(isProfileCompleted);
          await storeLoginStatus(true);
          await accessController.getProfileCompletionStatus();
          await accessController.isLogin();
          cartController.updateCartCount(cartCount);

          return firstName.isNotEmpty ? firstName : null;
        }
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      print("❌ Verify ERROR: ${e.response?.data}");
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      print("❌ Verify ERROR: $e");
      return 'Verification failed';
    }
  }

// ✅ METHOD 3: DELETE THIS ENTIRE METHOD - NOT NEEDED
// static String _convertPhoneToEmail(String phone) { ... }
// ❌ REMOVE COMPLETELY - Backend handles raw phone numbers!

  // static Future<String?> requestEmailLogin(String pEmailId) async {
  //   final dio = Dio();
  //   try {
  //     var data = {'email': pEmailId};

  //     final response = await dio.post(
  //       ApiConstants.requestEmailLoginEndpoint,
  //       data: data,
  //     );

  //     if (response.statusCode == 200) {
  //       return null;
  //     } else {
  //       return formatErrorMessages(response.data);
  //     }
  //   } on DioException catch (e) {
  //     return formatErrorMessages(e.response?.data);
  //   } catch (e) {
  //     print(e);
  //     return 'An unexpected error occurred';
  //   }
  // }

  // static Future<String?> sendOtpForLogin(
  //   String pEmailId,
  //   String pOtp,
  //   AccessController accessController,
  //   CartController cartController,
  // ) async {
  //   final dio = Dio();
  //   try {
  //     var data = {'email': pEmailId, 'otp': pOtp};

  //     final response = await dio.post(
  //       ApiConstants.otpVerifyEndpoint,
  //       data: data,
  //     );

  //     if (response.statusCode == 200) {
  //       final data = response.data['Data'];

  //       if (data != null) {
  //         final String accessToken = data['access'] ?? '';
  //         final String firstName = data['first_name'] ?? '';
  //         final bool isProfileCompleted = data['is_profile_completed'] ?? false;
  //         final int cartCount = data['total_items'] ?? 0;

  //         print("Access Token: $accessToken");
  //         print("First Name: $firstName");
  //         print("Is Profile Completed: $isProfileCompleted");
  //         print("Cart Count: $cartCount");

  //         // Storing values securely
  //         await storeToken(accessToken);
  //         await storeProfileCompletedStatus(isProfileCompleted);
  //         await storeLoginStatus(true);

  //         // Updating controller values
  //         await accessController.getProfileCompletionStatus();
  //         await accessController.isLogin();
  //         cartController.updateCartCount(cartCount);

  //         return firstName.isNotEmpty == true ? firstName : null;
  //       } else {
  //         return 'Error: ';
  //       }
  //     } else {
  //       return "Error: ${formatErrorMessages(response.data)}";
  //     }
  //   } on DioException catch (e) {
  //     return "Error: ${formatErrorMessages(e.response?.data)}";
  //   } catch (e) {
  //     return 'Error: An unexpected error occurred';
  //   }
  // }

  static Future<String?> addNameForLogin(
    String emailId,
    String firstName,
    AccessController accessController,
  ) async {
    try {
      final dioInstance = dio.Dio();
      final dio.Response response;

      var data = {'first_name': firstName};

      final token = await getToken();

      print("token ==> $token");

      if (token == null) {
        return 'No Token Found';
      }

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      response = await dioInstance.post(
        ApiConstants.firstNameCreateEndpoint,
        options: options,
        data: data,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> createUserAccount(
    String firstName,
    String lastName,
    String emailId,
    String mobileNumber,
    String organizationName,
    String licenseNumber,
    String bankName,
    String accountNumber,
    String ifscCode,
    String taxNumber,
    String organizationAddress,
    String location,
    String country,
    String state,
    String city,
    String address,
    String pincode,
    String password,
    String confirmPassword,
    AccessController accessController,
    bool isOrgAvailable,
  ) async {
    final dio = Dio();
    try {
      var data = {};

      if (isOrgAvailable) {
        data = {
          'first_name': firstName,
          'last_name': lastName,
          'email': emailId,
          'password': password,
          'confirm_password': confirmPassword,
          'profile': {
            'mobile_number': mobileNumber,
            'address': address,
            'city': city,
            'post_code': pincode,
            'country': country,
            'state': state
          },
          'organization': {
            'name': organizationName,
            'license_number': licenseNumber,
            'bank_name': bankName,
            'account_number': accountNumber,
            'ifsc': ifscCode,
            'tax_number': taxNumber,
            'address': organizationAddress,
            'location': location,
          }
        };
      } else {
        data = {
          'first_name': firstName,
          'last_name': lastName,
          'email': emailId,
          'password': password,
          'confirm_password': confirmPassword,
          'profile': {
            'mobile_number': mobileNumber,
            'address': address,
            'city': city,
            'post_code': pincode,
            'country': country,
            'state': state
          }
        };
      }

      final response = await dio.post(
        ApiConstants.customerSignupEndpoint,
        data: data,
      );

      if (response.statusCode == 200) {
        final data = response.data['Data'];
        final String accessToken = data['access'];

        await storeToken(accessToken);
        await storeLoginStatus(true);
        await accessController.getProfileCompletionStatus();
        await accessController.isLogin();
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> addAgentCode(String agentCode) async {
    final dio = Dio();
    try {
      var data = {'agent_code': agentCode};

      final token = await getToken();

      print("token ==> $token");

      if (token == null) {
        return 'No Token Found';
      }

      final options = Options(
        headers: {
          'Authorization': 'JWT $token',
        },
      );

      final response = await dio.post(
        ApiConstants.addAgentCodeEndpoint,
        options: options,
        data: data,
      );

      if (response.statusCode == 200) {
        return null;
      } else {
        return formatErrorMessages(response.data);
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }
}
