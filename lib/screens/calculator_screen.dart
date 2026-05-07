import 'package:flutter/material.dart';
import '../models/load_record.dart';
import '../services/load_calculator_service.dart';
import '../widgets/result_card.dart';
import '../services/storage_service.dart';
import 'history_screen.dart';
import '../lang/app_text.dart';

class CalculatorScreen extends StatefulWidget {
  final String language;
  final Function(String) onLanguageChanged;

  const CalculatorScreen({
    super.key,
    required this.language,
    required this.onLanguageChanged,
  });

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _applianceController = TextEditingController();
  final _voltageController = TextEditingController();
  final _currentController = TextEditingController();
  final _hoursController = TextEditingController();
  final _rateController = TextEditingController();
  LoadRecord? _record;

  @override
  void dispose() {
    _applianceController.dispose();
    _voltageController.dispose();
    _currentController.dispose();
    _hoursController.dispose();
    _rateController.dispose();
    super.dispose();
  }

  void _calculateLoad() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final String applianceName = _applianceController.text.trim();
    final double voltage = double.parse(_voltageController.text);
    final double current = double.parse(_currentController.text);
    final double hours = double.parse(_hoursController.text);
    final double rate = double.parse(_rateController.text);

    final LoadRecord result = LoadCalculatorService.calculate(
      applianceName: applianceName,
      voltage: voltage,
      current: current,
      hoursPerDay: hours,
      ratePerKwh: rate,
    );

    await StorageService.saveRecord(result);

    setState(() {
      _record = result;
    });

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppText.t('saved', widget.language)),
      ),
    );
  }

  void _clearForm() {
    _applianceController.clear();
    _voltageController.clear();
    _currentController.clear();
    _hoursController.clear();
    _rateController.clear();
    setState(() {
      _record = null;
    });
  }

  String? _validateText(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppText.t('required', widget.language);
    }
    return null;
  }

  String? _validateNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppText.t('required', widget.language);
    }
    final number = double.tryParse(value);
    if (number == null) {
      return AppText.t('invalid', widget.language);
    }
    if (number <= 0) {
      return AppText.t('greater', widget.language);
    }
    return null;
  }

  Widget _buildNumberField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        validator: _validateNumber,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        style: const TextStyle(fontFamily: 'monospace'),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon, size: 20),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppText.t('title', widget.language).toUpperCase()),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: DropdownButton<String>(
              value: widget.language,
              underline: const SizedBox(),
              dropdownColor: const Color(0xFF0D1B2A),
              icon: const Icon(Icons.language, color: Color(0xFF00E5FF)),
              items: const [
                DropdownMenuItem(value: 'en', child: Text('EN', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                DropdownMenuItem(value: 'am', child: Text('አማ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
              ],
              onChanged: (String? newValue) {
                if (newValue != null) {
                  widget.onLanguageChanged(newValue);
                }
              },
            ),
          ),
          IconButton(
            icon: const Icon(Icons.history_toggle_off),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HistoryScreen(language: widget.language),
                ),
              );
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topRight,
            radius: 1.5,
            colors: [
              colorScheme.primary.withOpacity(0.05),
              Colors.transparent,
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(
                  child: Icon(
                    Icons.bolt,
                    size: 64,
                    color: Color(0xFF00E5FF),
                  ),
                ),
                const SizedBox(height: 8),
                Center(
                  child: Text(
                    AppText.t('calculate', widget.language).toUpperCase(),
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.primary,
                      letterSpacing: 4,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                TextFormField(
                  controller: _applianceController,
                  validator: _validateText,
                  decoration: InputDecoration(
                    labelText: AppText.t('appliance', widget.language),
                    hintText: widget.language == 'en' ? 'e.g. Air Conditioner' : 'ፋን፣ ሂተር፣ ሞተር',
                    prefixIcon: const Icon(Icons.electrical_services),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildNumberField(
                        controller: _voltageController,
                        label: '${AppText.t('voltage', widget.language)} (V)',
                        hint: '230',
                        icon: Icons.electric_bolt,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildNumberField(
                        controller: _currentController,
                        label: '${AppText.t('current', widget.language)} (A)',
                        hint: '1.5',
                        icon: Icons.speed,
                      ),
                    ),
                  ],
                ),
                _buildNumberField(
                  controller: _hoursController,
                  label: AppText.t('hours', widget.language),
                  hint: '8',
                  icon: Icons.timer_outlined,
                ),
                _buildNumberField(
                  controller: _rateController,
                  label: AppText.t('rate', widget.language),
                  hint: '0.12',
                  icon: Icons.monetization_on_outlined,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: ElevatedButton.icon(
                        onPressed: _calculateLoad,
                        icon: const Icon(Icons.bolt_rounded),
                        label: Text(AppText.t('calculate', widget.language).toUpperCase()),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _clearForm,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: BorderSide(color: colorScheme.secondary),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          AppText.t('clear', widget.language).toUpperCase(),
                          style: TextStyle(color: colorScheme.secondary),
                        ),
                      ),
                    ),
                  ],
                ),
                if (_record != null) ResultCard(record: _record!, language: widget.language),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
