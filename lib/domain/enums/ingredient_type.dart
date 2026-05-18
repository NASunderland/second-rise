import 'package:second_rise/domain/domain.dart';

enum CommonIngredient {
  // flours
  breadFlour('Bread Flour', IngredientCategory.flour, MeasurementUnit.grams),
  wholeWheatFlour('Whole Wheat Flour', IngredientCategory.flour, MeasurementUnit.grams),
  ryeFlour('Rye Flour', IngredientCategory.flour, MeasurementUnit.grams),
  speltFlour('Spelt Flour', IngredientCategory.flour, MeasurementUnit.grams),

  // liquids
  water('Water', IngredientCategory.liquid, MeasurementUnit.grams),
  milk('Milk', IngredientCategory.liquid, MeasurementUnit.millilitres),

  // leavening
  starter('Starter', IngredientCategory.leavening, MeasurementUnit.grams),
  instantYeast('Instant Yeast', IngredientCategory.leavening, MeasurementUnit.grams),
  activeDryYeast('Active Dry Yeast', IngredientCategory.leavening, MeasurementUnit.grams),

  // seasoning
  salt('Salt', IngredientCategory.seasoning, MeasurementUnit.grams),
  sugar('Sugar', IngredientCategory.seasoning, MeasurementUnit.grams),

  // enrichments
  butter('Butter', IngredientCategory.enrichment, MeasurementUnit.grams),
  oil('Oil', IngredientCategory.enrichment, MeasurementUnit.millilitres),
  eggs('Eggs', IngredientCategory.enrichment, MeasurementUnit.grams);

  final String label;
  final IngredientCategory category;
  final MeasurementUnit defaultUnit;

  const CommonIngredient(this.label, this.category, this.defaultUnit);

  static List<CommonIngredient> forCategory(IngredientCategory category) =>
      values.where((i) => i.category == category).toList();

  static List<CommonIngredient> all() => values;
}

enum IngredientCategory {
  flour,
  liquid,
  leavening,
  seasoning,
  enrichment,
}

extension CommonIngredientEmoji on CommonIngredient {
  String get emoji => switch (this) {
  // Flours
    CommonIngredient.breadFlour => '🌾',
    CommonIngredient.wholeWheatFlour => '🌿',
    CommonIngredient.ryeFlour => '🟤',
    CommonIngredient.speltFlour => '🌱',

  // Liquids
    CommonIngredient.water => '💧',
    CommonIngredient.milk => '🥛',

  // Leavening
    CommonIngredient.starter => '🫙',
    CommonIngredient.instantYeast => '🟡',
    CommonIngredient.activeDryYeast => '🫧',

  // Seasoning
    CommonIngredient.salt => '🧂',
    CommonIngredient.sugar => '🍬',

  // Enrichments
    CommonIngredient.butter => '🧈',
    CommonIngredient.oil => '🫒',
    CommonIngredient.eggs => '🥚',
  };
}

extension CommonIngredientCategoryEmoji on IngredientCategory {
  String get emoji => switch (this) {
    IngredientCategory.flour => '🌾',
    IngredientCategory.liquid => '💧',
    IngredientCategory.leavening => '🫧',
    IngredientCategory.seasoning => '🧂',
    IngredientCategory.enrichment => '🧈',
  };
}