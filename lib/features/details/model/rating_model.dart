import 'package:flutter/widgets.dart';
import 'package:pisa/features/home_screen/model/recipe_model.dart';
import 'package:pisa/features/home_screen/model/user_model.dart';

class RatingModel {
  final int recipesRatingId;
  final int recipesId;
  final UserModel profile;
  final RecipeModel? recipe;
  final int ratingValue;
  final double ratingAverage;

  RatingModel({
    required this.recipesRatingId,
    required this.recipesId,
    required this.profile,
    this.recipe,
    required this.ratingValue,
    required this.ratingAverage,
  });

  factory RatingModel.fromJson(Map<String, dynamic> json) {
    return RatingModel(
      recipesRatingId: json['recipes_rating_id'],
      recipesId: json['recipes_id'],
      profile: UserModel.fromJson(json['profile']),
      recipe: json['recipe'] != null ? RecipeModel.fromJson(json['recipe']) : null,
      ratingValue: json['rating_value'],
      ratingAverage: (json['average_rating'] ?? 0).toDouble(),
    );
  }
}