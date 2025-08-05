/// Utility class for calculating various coin types based on steps and distance
class CoinCalculator {
  // Conversion ratios constants
  static const int stepsPerWWCoin = 100;
  static const int stepsPer50Kcal = 1000;
  static const double kcalPer1000Steps = 50;
  static const double co2PerKm = 175; // grams of CO2 per km
  static const double stepsPerKm = 1312; // average steps per km (approximate)
  static const double gramsPerCarbonCoin = 100;

  // Derived constants
  static const double co2PerStep = co2PerKm / stepsPerKm;

  /// Calculate WalkWing coins from steps
  /// Formula: steps / 100 = WW coins
  static int calculateWWCoins(int steps) {
    return (steps / stepsPerWWCoin).floor();
  }

  /// Calculate the number of claimable steps that can be converted to WW coins.
  /// These are the steps that make up full coins (i.e., steps - unclaimable steps).
  /// Formula: steps - (steps % stepsPerWWCoin)
  static int calculateClaimableSteps(int steps) {
    return steps - (steps % stepsPerWWCoin);
  }

  /// Calculate the number of unclaimable steps that do not make up a full WW coin.
  /// These are the steps remaining after claiming all possible coins.
  /// Formula: steps % stepsPerWWCoin
  static int calculateUnclaimableSteps(int steps) {
    return steps % stepsPerWWCoin;
  }

  /// Calculate calories burned from steps
  /// Formula: (steps / 1000) * 50 = calories
  static double calculateCalories(int steps) {
    return (steps / stepsPer50Kcal) * kcalPer1000Steps;
  }

  /// Calculate CO2 reduction in grams from steps
  /// Formula: steps * (175 / 1312) = grams of CO2
  static double calculateCO2Reduction(int steps) {
    return steps * co2PerStep;
  }

  /// Calculate CO2 reduction in grams from distance in kilometers
  /// Formula: distance * 175 = grams of CO2
  static double calculateCO2ReductionFromDistance(double distanceKm) {
    return distanceKm * co2PerKm;
  }

  /// Calculate carbon coins from CO2 reduction in grams
  /// Formula: grams / 100 = carbon coins
  static double calculateCarbonCoins(double co2Grams) {
    return co2Grams / gramsPerCarbonCoin;
  }

  /// Calculate carbon coins directly from steps
  /// Formula: (steps * (175 / 1312)) / 100 = carbon coins
  static double calculateCarbonCoinsFromSteps(int steps) {
    final co2Grams = calculateCO2Reduction(steps);
    return calculateCarbonCoins(co2Grams);
  }

  /// Calculate carbon coins directly from distance in kilometers
  /// Formula: (distance * 175) / 100 = carbon coins
  static double calculateCarbonCoinsFromDistance(double distanceKm) {
    final co2Grams = calculateCO2ReductionFromDistance(distanceKm);
    return calculateCarbonCoins(co2Grams);
  }

  /// Calculate distance in kilometers from steps
  /// Formula: steps / 1312 = kilometers
  static double calculateDistanceFromSteps(int steps) {
    return steps / stepsPerKm;
  }

  /// Calculate steps from distance in kilometers
  /// Formula: distance * 1312 = steps
  static int calculateStepsFromDistance(double distanceKm) {
    return (distanceKm * stepsPerKm).round();
  }
}
