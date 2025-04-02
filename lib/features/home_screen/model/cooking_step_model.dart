class CookingStepModel {
  int recipesId;
  int stepNumber;
  String cookingInstructionsKm;
  String cookingInstructionsEn;

  CookingStepModel({
    required this.recipesId,
    required this.stepNumber,
    required this.cookingInstructionsKm,
    required this.cookingInstructionsEn,
  });

  factory CookingStepModel.fromJson(Map<String, dynamic> json) {
    return CookingStepModel(
      recipesId: json['recipes_id'] ?? 0,
      stepNumber: json['steps_number'] ?? 0,
      cookingInstructionsKm: json['cooking_instruction_km'] ?? '',
      cookingInstructionsEn: json['cooking_instruction_en'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'recipes_id': recipesId,
      'steps_number': stepNumber,
      'cooking_instruction_km': cookingInstructionsKm,
      'cooking_instruction_en': cookingInstructionsEn,
    };
  }
}
