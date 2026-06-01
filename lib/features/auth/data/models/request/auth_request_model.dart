class AuthRequestModel {
  String? phoneNumber;
  String? otp;
  String? name;
  String? email;
  String? refreshToken;
  String? idToken;

  AuthRequestModel({
    this.phoneNumber,
    this.otp,
    this.name,
    this.email,
    this.refreshToken,
    this.idToken,
  });

  Map<String, dynamic> toJson() {
    final map = <String, String?>{};
    phoneNumber != null ? map['phoneNumber'] = phoneNumber : null;
    otp != null ? map['otpNumber'] = otp : null;
    name != null ? map['fullName'] = name : null;
    email != null ? map['email'] = email : null;
    refreshToken != null ? map['refreshToken'] = refreshToken : null;
    idToken != null ? map['idToken'] = idToken : null;
    return map;
  }
}
