import 'package:flutter/material.dart';

class TripBudgetScreen extends StatefulWidget {
  const TripBudgetScreen({super.key});

  @override
  State<TripBudgetScreen> createState() => _TripBudgetScreenState();
}

class _TripBudgetScreenState extends State<TripBudgetScreen> {
  final TextEditingController _lodgingController = TextEditingController();
  final TextEditingController _foodController = TextEditingController();

  // Paleta de colores para mejorar la presentación visual
  static const Color _primaryColor = Color(0xFF0F766E); // Verde azulado (teal)
  static const Color _secondaryColor = Color(0xFF0284C7); // Azul viaje
  static const Color _backgroundColor = Color(0xFFF4F7F8); // Fondo suave

  String? _resultText;
  bool _isError = false;

  @override
  void dispose() {
    _lodgingController.dispose();
    _foodController.dispose();
    super.dispose();
  }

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
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        // Subtítulo dentro de AppBar agrupado en una Column
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Presupuesto de Viaje',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            Text(
              'Jaquelin Anrango',
              style: TextStyle(fontSize: 13, color: Color(0xFFE0F2F1)),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Tarjeta de encabezado con título y subtítulo descriptivo
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFCBD5E1)),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ingresa tus costos diarios estimados',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Calcula el gasto de 1 día o proyecta tu semana de viaje.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _lodgingController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Costo diario de hospedaje',
                  hintText: 'Ej. 45.00',
                  prefixIcon: const Icon(Icons.hotel, color: _primaryColor),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _foodController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: 'Costo diario de alimentación',
                  hintText: 'Ej. 20.50',
                  prefixIcon: const Icon(Icons.restaurant, color: _secondaryColor),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _calculateOneDay,
                icon: const Icon(Icons.today),
                label: const Text('Calcular 1 día'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: _calculateSevenDays,
                icon: const Icon(Icons.date_range),
                label: const Text('Calcular semana (7 días)'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _secondaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _clearFields,
                icon: const Icon(Icons.cleaning_services_outlined),
                label: const Text('Limpiar'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF334155),
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFFCBD5E1)),
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              if (_resultText != null)
                Card(
                  elevation: 0,
                  color: _isError
                      ? Theme.of(context).colorScheme.errorContainer
                      : const Color(0xFFECFDF5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(
                      color: _isError
                          ? Theme.of(context).colorScheme.error
                          : const Color(0xFF10B981),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      _resultText!,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: _isError
                            ? Theme.of(context).colorScheme.onErrorContainer
                            : const Color(0xFF065F46),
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