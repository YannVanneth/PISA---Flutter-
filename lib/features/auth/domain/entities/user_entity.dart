class UserEntity {
  final int? userProfileId;
  final int? userId;
  final String? firstName;
  final String? lastName;
  final String? imageUrl;
  final String? email;
  final String? phoneNumber;
  final bool isVerified;
  final String? token;

  const UserEntity({
    this.userProfileId,
    this.userId,
    this.firstName,
    this.lastName,
    this.imageUrl,
    this.email,
    this.phoneNumber,
    this.isVerified = false,
    this.token,
  });

  String get fullName {
    final parts = [firstName, lastName]
        .where((s) => s != null && s.trim().isNotEmpty)
        .map((s) => s!.trim())
        .toList();
    return parts.isEmpty ? 'PISA Chef' : parts.join(' ');
  }

  UserEntity copyWith({
    int? userProfileId,
    int? userId,
    String? firstName,
    String? lastName,
    String? imageUrl,
    String? email,
    String? phoneNumber,
    bool? isVerified,
    String? token,
  }) {
    return UserEntity(
      userProfileId: userProfileId ?? this.userProfileId,
      userId: userId ?? this.userId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      imageUrl: imageUrl ?? this.imageUrl,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isVerified: isVerified ?? this.isVerified,
      token: token ?? this.token,
    );
  }
}
