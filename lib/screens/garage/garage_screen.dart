import 'package:flutter/material.dart';

import '../../database/database_helper.dart';

class GarageScreen extends StatefulWidget {
  const GarageScreen({super.key});

  @override
  State<GarageScreen> createState() => _GarageScreenState();
}

class _GarageScreenState extends State<GarageScreen> {
  List<Map<String, dynamic>> garage = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadGarage();
  }

  Future<void> loadGarage() async {
    final result = await DatabaseHelper.instance.getGarage();

    setState(() {
      garage = result;
      loading = false;
    });
  }

  Future<void> deleteCar(int id) async {
    await DatabaseHelper.instance.deleteGarageCar(id);
    await loadGarage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mój garaż"),
      ),
      body: loading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : garage.isEmpty
          ? const Center(
        child: Text(
          "Garaż jest pusty",
          style: TextStyle(fontSize: 22),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: garage.length,
        itemBuilder: (context, index) {
          final car = garage[index];

          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.directions_car),
              ),
              title: Text(
                "${car["brand"]} ${car["model"]}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Text(
                "Rok: ${car["year"]}",
              ),
              trailing: IconButton(
                icon: const Icon(
                  Icons.delete,
                  color: Colors.red,
                ),
                onPressed: () async {
                  await deleteCar(car["id"]);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}