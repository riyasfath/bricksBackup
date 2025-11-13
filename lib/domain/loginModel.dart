class UserSignInResponse {
  final String username;
  final String accessToken;
  final String userType;
  final int cartCount;

  UserSignInResponse({
    required this.username,
    required this.accessToken,
    required this.userType,
    required this.cartCount,
  });
}
