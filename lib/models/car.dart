class Car {
  final int? id;
  final String brand;
  final String model;
  final String year;
  final String engine;
  final String tireSize;
  final double frontPressure;
  final double rearPressure;
  final String michelinModel;

  const Car({
    this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.engine,
    required this.tireSize,
    required this.frontPressure,
    required this.rearPressure,
    required this.michelinModel,
  });

  factory Car.fromMap(Map<String, dynamic> map) {
    return Car(
      id: map["id"],
      brand: map["brand"],
      model: map["model"],
      year: map["year"],
      engine: map["engine"],
      tireSize: map["tireSize"],
      frontPressure: (map["frontPressure"] as num).toDouble(),
      rearPressure: (map["rearPressure"] as num).toDouble(),
      michelinModel: map["michelinModel"],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "brand": brand,
      "model": model,
      "year": year,
      "engine": engine,
      "tireSize": tireSize,
      "frontPressure": frontPressure,
      "rearPressure": rearPressure,
      "michelinModel": michelinModel,
    };
  }
}