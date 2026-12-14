import 'package:flutter/material.dart';

class TripBudgetScreen extends StatefulWidget {
  const TripBudgetScreen({super.key});

  @override
  State<TripBudgetScreen> createState() => _TripBudgetScreenState();
}

class _TripBudgetScreenState extends State<TripBudgetScreen> {
  final TextEditingController _lodgingController = TextEditingController();
  final TextEditingController _foodController = TextEditingController();

  String? _resultText;
  bool _isError = false;

  @override
  void dispose() {
    _lodgingController.dispose();
    _foodController.dispose();
    super.dispose();
  }

  /// Intenta leer y validar ambos campos usando double.tryParse.
  /// Retorna (lodging, food) si son válidos y no negativos, o null si hay error.
  (double, double)? _parseInputs() {
    final String lodgingRaw = _lodgingController.text.trim().replaceAll(',', '.');
    final String foodRaw = _foodController.text.trim().replaceAll(',', '.');

    if (lodgingRaw.isEmpty || foodRaw.isEmpty) {
      setState(() {
        _isError = true;
        _resultText =
            'Por favor ingresa ambos valores: costo diario de hospedaje y alimentación.';
      });
      return null;
    }

    final double? lodging = double.tryParse(lodgingRaw);
    final double? food = double.tryParse(foodRaw);

    if (lodging == null || food == null || lodging.isNaN || food.isNaN) {
      setState(() {
        _isError = true;
        _resultText =
            'Entrada no válida. Escribe solo números válidos (ejemplo: 35.50).';
      });
      return null;
    }

    if (lodging < 0 || food < 0) {
      setState(() {
        _isError = true;
        _resultText = 'Los costos diarios no pueden ser valores negativos.';
      });
      return null;
    }

    return (lodging, food);
  }

  void _calculateOneDay() {
    final parsed = _parseInputs();
    if (parsed == null) return;

    final (double lodging, double food) = parsed;
    final double dailyTotal = lodging + food;

    setState(() {
      _isError = false;
      _resultText =
          'Costo estimado (1 día):\n'
          'Hospedaje: \$${lodging.toStringAsFixed(2)}\n'
          'Alimentación: \$${food.toStringAsFixed(2)}\n'
          'Total diario: \$${dailyTotal.toStringAsFixed(2)}';
    });
  }

  void _calculateSevenDays() {
    final parsed = _parseInputs();
    if (parsed == null) return;

    final (double lodging, double food) = parsed;
    final double dailyTotal = lodging + food;
    final double weeklyTotal = dailyTotal * 7;

    setState(() {
      _isError = false;
      _resultText =
          'Costo estimado (7 días):\n'
          'Total por día: \$${dailyTotal.toStringAsFixed(2)}\n'
          'Total semana (7 días): \$${weeklyTotal.toStringAsFixed(2)}';
    });
  }

  void _clearFields() {
    _lodgingController.clear();
    _foodController.clear();
    setState(() {
      _isError = false;
      _resultText = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Presupuesto de Viaje'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Ingresa tus costos diarios estimados',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _lodgingController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Costo diario de hospedaje',
                  hintText: 'Ej. 45.00',
                  prefixIcon: Icon(Icons.hotel),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _foodController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Costo diario de alimentación',
                  hintText: 'Ej. 20.50',
                  prefixIcon: Icon(Icons.restaurant),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _calculateOneDay,
                icon: const Icon(Icons.today),
                label: const Text('Calcular 1 día'),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: _calculateSevenDays,
                icon: const Icon(Icons.date_range),
                label: const Text('Calcular semana (7 días)'),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _clearFields,
                icon: const Icon(Icons.cleaning_services_outlined),
                label: const Text('Limpiar'),
              ),
              const SizedBox(height: 24),
              if (_resultText != null)
                Card(
                  color: _isError
                      ? Theme.of(context).colorScheme.errorContainer
                      : Theme.of(context).colorScheme.secondaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      _resultText!,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: _isError
                            ? Theme.of(context).colorScheme.onErrorContainer
                            : Theme.of(context).colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}