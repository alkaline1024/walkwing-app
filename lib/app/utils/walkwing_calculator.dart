/// Utility class for calculating various point types based on steps and distance
class WalkwingCalculator {
  // Conversion ratios constants
  static const int stepsPerWWPoint = 100;
  static const int stepsPer50Kcal = 1000;
  static const double kcalPer1000Steps = 50;
  static const double co2PerKm = 175; // grams of CO2 per km
  static const double stepsPerKm = 1312; // average steps per km (approximate)
  static const double gramsPerCarbonPoint = 100;

  // Derived constants
  static const double co2PerStep = co2PerKm / stepsPerKm;

  /// Calculate WalkWing points from steps
  /// Formula: steps / 100 = WW points
  static int calculateWWPoints(int steps) {
    return (steps / stepsPerWWPoint).floor();
  }

  /// Calculate the number of claimable steps that can be converted to WW points.
  /// These are the steps that make up full points (i.e., steps - unclaimable steps).
  /// Formula: steps - (steps % stepsPerWWPoint)
  static int calculateClaimableSteps(int steps) {
    return steps - (steps % stepsPerWWPoint);
  }

  /// Calculate the number of unclaimable steps that do not make up a full WW point.
  /// These are the steps remaining after claiming all possible points.
  /// Formula: steps % stepsPerWWPoint
  static int calculateUnclaimableSteps(int steps) {
    return steps % stepsPerWWPoint;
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

  /// Calculate carbon points from CO2 reduction in grams
  /// Formula: grams / 100 = carbon points
  static double calculateCarbonPoints(double co2Grams) {
    return co2Grams / gramsPerCarbonPoint;
  }

  /// Calculate carbon points directly from steps
  /// Formula: (steps * (175 / 1312)) / 100 = carbon points
  static double calculateCarbonPointsFromSteps(int steps) {
    final co2Grams = calculateCO2Reduction(steps);
    return calculateCarbonPoints(co2Grams);
  }

  /// Calculate carbon points directly from distance in kilometers
  /// Formula: (distance * 175) / 100 = carbon points
  static double calculateCarbonPointsFromDistance(double distanceKm) {
    final co2Grams = calculateCO2ReductionFromDistance(distanceKm);
    return calculateCarbonPoints(co2Grams);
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
