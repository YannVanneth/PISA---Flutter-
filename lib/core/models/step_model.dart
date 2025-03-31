class CookingStepModel {
  final int cookingStepsId;
  final int recipesId;
  final int stepsNumber;
  final String cookingInstructionEn;
  final String cookingInstructionKm;
  final String? createdAt;
  final String? updatedAt;

  CookingStepModel({
    required this.cookingStepsId,
    required this.recipesId,
    required this.stepsNumber,
    required this.cookingInstructionEn,
    required this.cookingInstructionKm,
    this.createdAt,
    this.updatedAt,
  });

  factory CookingStepModel.fromJson(Map<String, dynamic> json) {
    return CookingStepModel(
      cookingStepsId: json['cooking_steps_id'] ?? 0,
      recipesId: json['recipes_id'] ?? 0,
      stepsNumber: json['steps_number'] ?? 0,
      cookingInstructionEn: json['cooking_instruction_en'] ?? '',
      cookingInstructionKm: json['cooking_instruction_km'] ?? '',
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cooking_steps_id': cookingStepsId,
      'recipes_id': recipesId,
      'steps_number': stepsNumber,
      'cooking_instruction_en': cookingInstructionEn,
      'cooking_instruction_km': cookingInstructionKm,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
