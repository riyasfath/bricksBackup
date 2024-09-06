import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final FlutterSecureStorage storage = FlutterSecureStorage();

Future<void> storeToken(String token) async {
  print("---token stored successfully---");
  await storage.write(
    key: 'jwt_token',
    value: token,
  );

}

Future<String?> getToken() async {
  print("---token is getting successfully---");
  return await storage.read(key: 'jwt_token');
}

Future<void> deleteToken() async {
  await storage.delete(key: 'Jwt_token');
  print("---- token deleted successfully");
}
