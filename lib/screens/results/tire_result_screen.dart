import 'package:flutter/material.dart';

import '../../models/car.dart';
import '../../repositories/car_repository.dart';

class TireResultScreen extends StatefulWidget {
  final String brand;
  final String model;
  final String year;

  const TireResultScreen({
    super.key,
    required this.brand,
    required this.model,
    required this.year,
  });

  @override
  State<TireResultScreen> createState() => _TireResultScreenState();
}

class _TireResultScreenState extends State<TireResultScreen> {
  Car? car;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadCar();
  }

  Future<void> loadCar() async {
    final result = await CarRepository.instance.getCar(
      widget.brand,
      widget.model,
      widget.year,
    );

    setState(() {
      car = result;
      loading = false;
    });
  }

  Future<void> addToGarage() async {
    await CarRepository.instance.addGarageCar(
      widget.brand,
      widget.model,
      widget.year,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Samochód został dodany do garażu."),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (car == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Dobór opony"),
        ),
        body: const Center(
          child: Text(
            "Nie znaleziono danych.",
            style: TextStyle(fontSize: 20),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Wynik doboru"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(
                      Icons.directions_car,
                      size: 70,
                      color: Colors.amber,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "${car!.brand} ${car!.model}",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      car!.year,
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      car!.engine,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(Icons.tire_repair),
                title: const Text("Rozmiar opony"),
                subtitle: Text(
                  car!.tireSize,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.speed),
                    title: const Text("Ciśnienie przód"),
                    trailing: Text(
                      "${car!.frontPressure} bar",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.speed),
                    title: const Text("Ciśnienie tył"),
                    trailing: Text(
                      "${car!.rearPressure} bar",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.verified,
                  color: Colors.green,
                ),
                title: const Text("Polecana opona Michelin"),
                subtitle: Text(
                  car!.michelinModel,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: addToGarage,
              icon: const Icon(Icons.garage),
              label: const Text(
                "Dodaj do garażu",
                style: TextStyle(fontSize: 18),
              ),
            ),

            const SizedBox(height: 10),

            OutlinedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text("Powrót"),
            ),
          ],
        ),
      ),
    );
  }
}