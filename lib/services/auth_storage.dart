import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const FlutterSecureStorage storage = FlutterSecureStorage();

Future<void> storeToken(String token) async {
  await storage.write(
    key: 'jwt_token',
    value: token,
  );
}

Future<String?> getToken() async {
  return await storage.read(key: 'jwt_token');
}

Future<void> deleteToken() async {
  await storage.delete(key: 'jwt_token');
}

Future<void> storeSessionId(String sessionId) async {
  await storage.write(
    key: 'sessionid',
    value: sessionId,
  );
}

Future<String?> getStoredSessionId() async {
  return await storage.read(key: 'sessionid');
}

Future<void> deleteSessionId() async {
  await storage.delete(key: 'sessionid');
}

Future<void> storeLoginStatus(bool status) async {
  await storage.write(
    key: 'login_status',
    value: status.toString(),
  );
}

Future<bool> getLoginStatus() async {
  String? status = await storage.read(key: 'login_status');
  return status == 'true';
}

Future<void> storeUserType(String userType) async {
  await storage.write(
    key: 'user_type',
    value: userType,
  );
}

Future<String?> getUserType() async {
  return await storage.read(key: 'user_type');
}

Future<void> deleteUserType() async {
  await storage.delete(key: 'user_type');
}

Future<void> storeProfileCompletedStatus(bool status) async {
  await storage.write(
    key: 'is_profile_completed',
    value: status.toString(),
  );
}

Future<bool> getProfileCompletedStatus() async {
  String? status = await storage.read(key: 'is_profile_completed');
  return status == 'true';
}