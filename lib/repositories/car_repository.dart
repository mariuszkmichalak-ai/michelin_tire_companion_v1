import '../database/database_helper.dart';
import '../models/car.dart';

class CarRepository {
  CarRepository._();

  static final CarRepository instance = CarRepository._();

  final DatabaseHelper _database = DatabaseHelper.instance;

  Future<Car?> getCar(
      String brand,
      String model,
      String year,
      ) async {
    final result = await _database.getCar(
      brand,
      model,
      year,
    );

    if (result == null) {
      return null;
    }

    return Car.fromMap(result);
  }

  Future<List<Map<String, dynamic>>> getGarage() async {
    return await _database.getGarage();
  }

  Future<void> addGarageCar(
      String brand,
      String model,
      String year,
      ) async {
    await _database.addGarageCar(
      brand,
      model,
      year,
    );
  }

  Future<void> deleteGarageCar(int id) async {
    await _database.deleteGarageCar(id);
  }
}