class LoginResponse {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String gender;
  final String image;
  final String accessToken;
  final String refreshToken;

  const LoginResponse(
    this.id,
    this.username,
    this.email,
    this.firstName,
    this.lastName,
    this.gender,
    this.image,
    this.accessToken,
    this.refreshToken,
  );

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
    json['id'],
    json['username'],
    json['email'],
    json['firstName'],
    json['lastName'],
    json['gender'],
    json['image'],
    json['accessToken'],
    json['refreshToken'],
  );
}
