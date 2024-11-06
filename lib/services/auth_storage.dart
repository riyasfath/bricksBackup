import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

Future<String?> getSessionId() async {
  return await storage.read(key: 'sessionid');
}
