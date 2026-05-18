enum MeasurementUnit {
  // weight
  grams('g', MeasurementCategory.weight),
  ounces('oz', MeasurementCategory.weight),
  kilograms('kg', MeasurementCategory.weight),
  pounds('lb', MeasurementCategory.weight),

  // volume
  millilitres('ml', MeasurementCategory.volume),
  litres('l', MeasurementCategory.volume),
  fluidOunces('fl oz', MeasurementCategory.volume),

  // temperature
  celsius('°C', MeasurementCategory.temperature),
  fahrenheit('°F', MeasurementCategory.temperature),

  // time
  seconds('s', MeasurementCategory.time),
  minutes('min', MeasurementCategory.time);

  final String symbol;
  final MeasurementCategory category;

  const MeasurementUnit(this.symbol, this.category);
}

enum MeasurementCategory {
  weight,
  volume,
  temperature,
  time,
}