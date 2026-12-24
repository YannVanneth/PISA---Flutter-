import 'package:pisa/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    super.userProfileId,
    super.userId,
    super.firstName,
    super.lastName,
    super.imageUrl,
    super.email,
    super.phoneNumber,
    super.isVerified = false,
    super.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final rawVerified = json['is_verified'];
    final verified =
        rawVerified == true || rawVerified == 1 || rawVerified == '1';

    return UserModel(
      userId: int.tryParse('${json['user_id'] ?? ''}'),
      userProfileId: int.tryParse('${json['user_profile_id'] ?? ''}'),
      firstName: json['first_name']?.toString(),
      lastName: json['last_name']?.toString(),
      imageUrl: json['image_url']?.toString(),
      email: json['email']?.toString(),
      phoneNumber: json['phone_number']?.toString(),
      isVerified: verified,
      token: json['token']?.toString(),
    );
  }

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      userProfileId: entity.userProfileId,
      userId: entity.userId,
      firstName: entity.firstName,
      lastName: entity.lastName,
      imageUrl: entity.imageUrl,
      email: entity.email,
      phoneNumber: entity.phoneNumber,
      isVerified: entity.isVerified,
      token: entity.token,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'user_profile_id': userProfileId,
      'first_name': firstName,
      'last_name': lastName,
      'image_url': imageUrl,
      'email': email,
      'phone_number': phoneNumber,
      'is_verified': isVerified ? 1 : 0,
      'token': token,
    };
  }
}
