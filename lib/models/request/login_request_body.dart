class LoginRequestBody {
  final String username;
  final String password;

  const LoginRequestBody(this.username, this.password);

  Map<String ,dynamic> toJson() => {'username':username,'password':password};


}