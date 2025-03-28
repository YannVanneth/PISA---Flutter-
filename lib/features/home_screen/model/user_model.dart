class UserModel {
  int? userProfileId;
  int? userId;
  String? firstName;
  String? lastName;
  String? imageURL;
  String? email;
  String? phoneNumber;
  bool? isVerified;
  String? otpCode;
  String? otpCodeExpireAt;
  String? createdAt;
  String? updatedAt;
  String? token;

  UserModel(
      {this.userProfileId,
      this.firstName,
      this.lastName,
      this.imageURL,
      this.email,
      this.phoneNumber,
      this.isVerified,
      this.otpCode,
      this.otpCodeExpireAt,
      this.createdAt,
      this.updatedAt,
      this.userId,
      this.token});

  UserModel.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    userProfileId = json['user_profile_id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    imageURL = json['image_url'];
    email = json['email'];
    phoneNumber = json['phone_number'];
    isVerified = json['is_verified'] == 0 ? false : true;
    otpCode = json['otp_code'];
    otpCodeExpireAt = json['otp_code_expire_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'user_profile_id': userProfileId,
      'first_name': firstName,
      'last_name': lastName,
      'image_url': imageURL,
      'email': email,
      'phone_number': phoneNumber,
      'is_verified': isVerified,
      'otp_code': otpCode,
      'otp_code_expire_at': otpCodeExpireAt,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'token': token
    };
  }
}
