class FavoriteModel {
  final int? recipesFavoriteId;
  final int recipesId;
  final int profileId;
  final int favoriteStatus;

  FavoriteModel({
    this.recipesFavoriteId,
    required this.recipesId,
    required this.profileId,
    required this.favoriteStatus,
  });

  bool get isFavorite => favoriteStatus == 1;

  static int statusFromBool(bool isFavorite) => isFavorite ? 1 : 0;

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return FavoriteModel(
      recipesFavoriteId: json['recipes_favorite_id'] ?? 0,
      recipesId: json['recipes_id'] ?? 0,
      profileId: json['profile_id'] ?? 0,
      favoriteStatus: json['favorite_status'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'recipes_favorite_id': recipesFavoriteId,
      'recipes_id': recipesId,
      'profile_id': profileId,
      'favorite_status': favoriteStatus,
    };
  }
}