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
        await storeUserType(userType);
        await accessController.checkUserType();
        await storeLoginStatus(true);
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

//========= old edit profile =============

  // static Future<String?> editUserProfile(
  //   String pPhoneNumber,
  //   String pAddress,
  //   String pPincode,
  //   String pCity,
  //   String pState,
  //   String pCountry,
  // ) async {
  //   final dio = Dio();

  //   try {
  //     final token = await getToken();

  //     if (token == null) {
  //       print('No token found');
  //       return null;
  //     }

  //     final options = Options(
  //       headers: {
  //         'Authorization': 'JWT $token',
  //       },
  //     );

  //     var data = {
  //       'phone': pPhoneNumber,
  //       'address': pAddress,
  //       'city': pCity,
  //       'post_code': pPincode,
  //       'country': pCountry,
  //       'state': pState,
  //     };

  //     final response = await dio.patch(
  //       ApiConstants.userProfileEndpoint,
  //       options: options,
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
  //     return 'An unexpected error occurred';
  //   }
  // }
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
        ApiConstants.userTempRegisterEndpoint,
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

    print("----------- user token ==> $token");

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

  static Future<String?> requestEmailLogin(String pEmailId) async {
    final dio = Dio();
    try {
      var data = {'email': pEmailId};

      final response = await dio.post(
        ApiConstants.requestEmailLoginEndpoint,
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

  static Future<String?> sendOtpForLogin(
    String pEmailId,
    String pOtp,
    AccessController accessController,
  ) async {
    final dio = Dio();
    try {
      print("--------------------------- started  -------------------- > ");
      var data = {'email': pEmailId, 'otp': pOtp};

      final response = await dio.post(
        ApiConstants.otpVerifyEndpoint,
        data: data,
      );

      if (response.statusCode == 200) {
        print("--------------------------- true -------------------- > ");
        final data = response.data['Data'];
        String name = (data["name"] ?? "").trim();
        String userType = (data["name"]);
        final String accessToken = response.data['access'];
        bool isProfileCompleted = data['is_profile_completed'];

        print("accessToken ==> $accessToken");

        await storeToken(accessToken);
        await storeProfileCompletedStatus(isProfileCompleted);
        await storeUserType(userType);
        await storeLoginStatus(true);
        await accessController.checkUserType();
        await accessController.isLogin();
        return name.isNotEmpty ? name : null;
      } else {
        return "Error: ${formatErrorMessages(response.data)}";
      }
    } on DioException catch (e) {
      return formatErrorMessages(e.response?.data);
    } catch (e) {
      return 'An unexpected error occurred';
    }
  }

  static Future<String?> addNameForLogin(
    String emailId,
    String firstName,
    AccessController accessController,
  ) async {
    try {
      final dioInstance = dio.Dio();
      final dio.Response response;

      var data = {'email': emailId, 'name': firstName};

      if (accessController.checkingIsLoggedIn.value) {
        print("---------- user is === login ------");
        final token = await getToken();

        if (token == null) {
          return 'No Token Found';
        }

        final options = Options(
          headers: {
            'Authorization': 'JWT $token',
          },
        );

        response = await dioInstance.post(
          ApiConstants.userTempRegisterEndpoint,
          options: options,
          data: data,
        );
      } else {
        print("---------- user is not login ------");
        final sessionId = await getStoredSessionId();

        if (sessionId == null) {
          print("---------- session id is null ------");
          response = await dioInstance.post(
            ApiConstants.userTempRegisterEndpoint,
            data: data,
          );
        } else {
          print("---------- session id is not null ------");
          final options = Options(
            headers: {
              'Cookie': 'sessionid=$sessionId',
            },
          );

          response = await dioInstance.post(
            ApiConstants.userTempRegisterEndpoint,
            options: options,
            data: data,
          );
        }
      }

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
  ) async {
    final dio = Dio();
    try {
      var data = {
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

      final response = await dio.post(
        ApiConstants.customerSignupEndpoint,
        data: data,
      );

      if (response.statusCode == 200) {
        final data = response.data['Data'];
        final String accessToken = data['access'];
        final String userType = data['user_type'];
        await storeLoginStatus(true);

        await storeToken(accessToken);
        await storeUserType(userType);
        await accessController.checkUserType();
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
