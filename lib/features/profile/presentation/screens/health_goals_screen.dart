import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HealthGoalsScreen extends StatefulWidget {
  const HealthGoalsScreen({super.key});

  @override
  State<HealthGoalsScreen> createState() => _HealthGoalsScreenState();
}

class _HealthGoalsScreenState extends State<HealthGoalsScreen> {
  static const _green = Color(0xFF2E7D32);

  double _calorieGoal = 1850;
  double _targetWeight = 70;
  String _dietType = 'Keto Diet';
  double _waterGoal = 3.0; // in Liters
  bool _isLoading = true;

  final List<String> _dietOptions = [
    'Keto Diet',
    'Vegetarian',
    'Vegan',
    'Low Carb',
    'Balanced'
  ];

  @override
  void initState() {
    super.initState();
    _loadGoals();
  }

  Future<void> _loadGoals() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _calorieGoal = (prefs.getInt('health_calorie_goal') ?? 1850).toDouble();
      _targetWeight = (prefs.getInt('health_target_weight') ?? 70).toDouble();
      _dietType = prefs.getString('health_diet_type') ?? 'Keto Diet';
      _waterGoal = prefs.getDouble('health_water_goal') ?? 3.0;
      _isLoading = false;
    });
  }

  Future<void> _saveGoals() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('health_calorie_goal', _calorieGoal.round());
    await prefs.setInt('health_target_weight', _targetWeight.round());
    await prefs.setString('health_diet_type', _dietType);
    await prefs.setDouble('health_water_goal', _waterGoal);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: _green,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 12),
            Text('تم حفظ الأهداف الصحية بنجاح!', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F7F1),
      appBar: AppBar(
        title: const Text('Health Goals', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: _green))
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                // Calorie Card
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Daily Calorie Goal',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            Text(
                              '${_calorieGoal.round()} kcal',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: _green,
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 8),
                        Slider(
                          value: _calorieGoal,
                          min: 1200,
                          max: 4000,
                          divisions: 56, // 50 kcal steps
                          activeColor: _green,
                          inactiveColor: _green.withValues(alpha: 0.15),
                          onChanged: (val) {
                            setState(() {
                              _calorieGoal = val;
                            });
                          },
                        ),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('1200 kcal', style: TextStyle(color: Colors.grey, fontSize: 12)),
                            Text('4000 kcal', style: TextStyle(color: Colors.grey, fontSize: 12)),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Weight Card
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Target Weight',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            Text(
                              '${_targetWeight.round()} kg',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: _green,
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 8),
                        Slider(
                          value: _targetWeight,
                          min: 40,
                          max: 150,
                          divisions: 110,
                          activeColor: _green,
                          inactiveColor: _green.withValues(alpha: 0.15),
                          onChanged: (val) {
                            setState(() {
                              _targetWeight = val;
                            });
                          },
                        ),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('40 kg', style: TextStyle(color: Colors.grey, fontSize: 12)),
                            Text('150 kg', style: TextStyle(color: Colors.grey, fontSize: 12)),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Diet Type Card
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Preferred Diet Type',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _dietOptions.map((diet) {
                            final isSelected = _dietType == diet;
                            return ChoiceChip(
                              label: Text(diet),
                              selected: isSelected,
                              selectedColor: _green,
                              backgroundColor: Colors.grey.shade100,
                              labelStyle: TextStyle(
                                color: isSelected ? Colors.white : Colors.black87,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              ),
                              onSelected: (selected) {
                                if (selected) {
                                  setState(() {
                                    _dietType = diet;
                                  });
                                }
                              },
                            );
                          }).toList(),
                        )
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Water Goal Card
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Daily Water Intake Goal',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            Text(
                              '${_waterGoal.toStringAsFixed(1)} L',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: _green,
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 8),
                        Slider(
                          value: _waterGoal,
                          min: 1.0,
                          max: 6.0,
                          divisions: 10, // 0.5 Liters steps
                          activeColor: _green,
                          inactiveColor: _green.withValues(alpha: 0.15),
                          onChanged: (val) {
                            setState(() {
                              _waterGoal = val;
                            });
                          },
                        ),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('1.0 L', style: TextStyle(color: Colors.grey, fontSize: 12)),
                            Text('6.0 L', style: TextStyle(color: Colors.grey, fontSize: 12)),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Save button
                SizedBox(
                  height: 54,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _saveGoals,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Save Goals',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
