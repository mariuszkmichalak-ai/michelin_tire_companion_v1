import 'package:flutter/material.dart';

import '../../data/car_brands.dart';
import '../../data/car_models.dart';
import '../../data/car_years.dart';
import '../results/tire_result_screen.dart';

class TireSelectorScreen extends StatefulWidget {
  const TireSelectorScreen({super.key});

  @override
  State<TireSelectorScreen> createState() => _TireSelectorScreenState();
}

class _TireSelectorScreenState extends State<TireSelectorScreen> {
  String? _selectedBrand;
  String? _selectedModel;
  String? _selectedYear;

  List<String> get _availableModels {
    if (_selectedBrand == null) return [];
    return carModels[_selectedBrand] ?? [];
  }

  List<String> get _availableYears {
    if (_selectedBrand == null || _selectedModel == null) return [];
    return carYears['${_selectedBrand}_$_selectedModel'] ?? [];
  }

  bool get _canSearch =>
      _selectedBrand != null &&
          _selectedModel != null &&
          _selectedYear != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dobierz oponę'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<String>(
              key: const ValueKey('brand'),
              initialValue: _selectedBrand,
              decoration: const InputDecoration(
                labelText: 'Marka',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.directions_car),
              ),
              items: carBrands
                  .map(
                    (brand) => DropdownMenuItem(
                  value: brand.name,
                  child: Text(brand.name),
                ),
              )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedBrand = value;
                  _selectedModel = null;
                  _selectedYear = null;
                });
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              key: ValueKey('model_$_selectedBrand'),
              initialValue: _selectedModel,
              decoration: const InputDecoration(
                labelText: 'Model',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.car_rental),
              ),
              items: _availableModels
                  .map(
                    (model) => DropdownMenuItem(
                  value: model,
                  child: Text(model),
                ),
              )
                  .toList(),
              onChanged: _selectedBrand == null
                  ? null
                  : (value) {
                setState(() {
                  _selectedModel = value;
                  _selectedYear = null;
                });
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              key: ValueKey('year_${_selectedBrand}_$_selectedModel'),
              initialValue: _selectedYear,
              decoration: const InputDecoration(
                labelText: 'Rok produkcji',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.calendar_month),
              ),
              items: _availableYears
                  .map(
                    (year) => DropdownMenuItem(
                  value: year,
                  child: Text(year),
                ),
              )
                  .toList(),
              onChanged: _selectedModel == null
                  ? null
                  : (value) {
                setState(() {
                  _selectedYear = value;
                });
              },
            ),
            const SizedBox(height: 24),
            if (_canSearch)
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.directions_car, color: Colors.amber),
                          SizedBox(width: 8),
                          Text(
                            'Wybrany pojazd',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      Text("Marka: $_selectedBrand"),
                      const SizedBox(height: 8),
                      Text("Model: $_selectedModel"),
                      const SizedBox(height: 8),
                      Text("Rok: $_selectedYear"),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 24),
            SizedBox(
              height: 55,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.search),
                label: const Text(
                  "Szukaj opony",
                  style: TextStyle(fontSize: 18),
                ),
                onPressed: !_canSearch
                    ? null
                    : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TireResultScreen(
                        brand: _selectedBrand!,
                        model: _selectedModel!,
                        year: _selectedYear!,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}