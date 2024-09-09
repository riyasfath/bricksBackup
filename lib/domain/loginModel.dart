class UserSignInResponse {
  final String username;
  final String accessToken;
  final String userType;

  UserSignInResponse({
    required this.username,
    required this.accessToken,
    required this.userType,
  });
}
