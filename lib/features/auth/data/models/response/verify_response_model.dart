class VerifyResponseModel {
  String accessToken;
  String refreshToken;

  VerifyResponseModel({required this.accessToken, required this.refreshToken});

  factory VerifyResponseModel.fromJson(Map<String, dynamic> json) =>
      VerifyResponseModel(
        accessToken: json["accessToken"],
        refreshToken: json["refreshToken"],
      );
}
