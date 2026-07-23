import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  static const _green = Color(0xFF2E7D32);
  List<Map<String, dynamic>> _cards = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCards();
  }

  Future<void> _loadCards() async {
    final prefs = await SharedPreferences.getInstance();
    final String? cardsJson = prefs.getString('saved_payment_cards');

    if (cardsJson != null) {
      try {
        final List<dynamic> decoded = json.decode(cardsJson);
        setState(() {
          _cards = decoded.map((e) => Map<String, dynamic>.from(e)).toList();
          _isLoading = false;
        });
      } catch (_) {
        _loadDefaultCards();
      }
    } else {
      _loadDefaultCards();
    }
  }

  void _loadDefaultCards() {
    setState(() {
      _cards = [
        {
          'id': '1',
          'cardholder': 'Elena Rodriguez',
          'number': '4242424242424242',
          'expiry': '12/28',
          'type': 'Visa',
          'isDefault': true,
          'colorIndex': 0, // Green gradient
        },
        {
          'id': '2',
          'cardholder': 'Elena Rodriguez',
          'number': '5412759988888888',
          'expiry': '09/27',
          'type': 'Mastercard',
          'isDefault': false,
          'colorIndex': 1, // Purple gradient
        }
      ];
      _isLoading = false;
    });
    _saveCards();
  }

  Future<void> _saveCards() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('saved_payment_cards', json.encode(_cards));
  }

  Future<void> _setDefault(String id) async {
    setState(() {
      for (var card in _cards) {
        card['isDefault'] = (card['id'] == id);
      }
    });
    await _saveCards();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('تم تعيين البطاقة كافتراضية بنجاح'),
        backgroundColor: _green,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Future<void> _deleteCard(String id) async {
    final cardToDelete = _cards.firstWhere((element) => element['id'] == id);
    if (cardToDelete['isDefault'] && _cards.length > 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يرجى تعيين بطاقة افتراضية أخرى أولاً قبل حذف هذه البطاقة'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد الحذف', textAlign: TextAlign.right),
        content: const Text('هل أنت متأكد من رغبتك في حذف هذه البطاقة؟', textAlign: TextAlign.right),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('حذف', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      setState(() {
        _cards.removeWhere((element) => element['id'] == id);
        // If we deleted the default card, set another as default
        if (cardToDelete['isDefault'] && _cards.isNotEmpty) {
          _cards[0]['isDefault'] = true;
        }
      });
      await _saveCards();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم حذف البطاقة بنجاح'), backgroundColor: Colors.red),
      );
    }
  }

  void _showAddCardSheet() {
    final formKey = GlobalKey<FormState>();
    String cardholder = '';
    String number = '';
    String expiry = '';
    String cvv = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 24,
            left: 24,
            right: 24,
          ),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Add New Card',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      )
                    ],
                  ),
                  const Divider(),
                  const SizedBox(height: 16),
                  // Cardholder Name
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Cardholder Name',
                      prefixIcon: const Icon(Icons.person),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    validator: (val) =>
                        (val == null || val.trim().isEmpty) ? 'Please enter name' : null,
                    onSaved: (val) => cardholder = val!.trim(),
                  ),
                  const SizedBox(height: 16),
                  // Card Number
                  TextFormField(
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(16),
                    ],
                    decoration: InputDecoration(
                      labelText: 'Card Number',
                      hintText: '16 digits',
                      prefixIcon: const Icon(Icons.credit_card),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    validator: (val) =>
                        (val == null || val.length != 16) ? 'Please enter 16 digits' : null,
                    onSaved: (val) => number = val!,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      // Expiry
                      Expanded(
                        child: TextFormField(
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(5),
                          ],
                          decoration: InputDecoration(
                            labelText: 'Expiry Date',
                            hintText: 'MM/YY',
                            prefixIcon: const Icon(Icons.calendar_today),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          validator: (val) {
                            if (val == null || val.length != 5 || !val.contains('/')) {
                              return 'MM/YY required';
                            }
                            return null;
                          },
                          onSaved: (val) => expiry = val!,
                        ),
                      ),
                      const SizedBox(width: 16),
                      // CVV
                      Expanded(
                        child: TextFormField(
                          keyboardType: TextInputType.number,
                          obscureText: true,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(3),
                          ],
                          decoration: InputDecoration(
                            labelText: 'CVV',
                            hintText: '3 digits',
                            prefixIcon: const Icon(Icons.lock),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          validator: (val) =>
                              (val == null || val.length != 3) ? '3 digits required' : null,
                          onSaved: (val) => cvv = val!,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          formKey.currentState!.save();
                          setState(() {
                            // Detect card type based on number starting digit
                            String type = 'Visa';
                            if (number.startsWith('5')) {
                              type = 'Mastercard';
                            }

                            _cards.add({
                              'id': DateTime.now().millisecondsSinceEpoch.toString(),
                              'cardholder': cardholder,
                              'number': number,
                              'expiry': expiry,
                              'type': type,
                              'cvv': cvv,
                              'isDefault': _cards.isEmpty,
                              'colorIndex': (_cards.length) % 3,
                            });
                          });
                          _saveCards();
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('تمت إضافة البطاقة بنجاح!'),
                              backgroundColor: _green,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Save Card', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Helper helper to get card color gradients
  Gradient _getCardGradient(int index) {
    switch (index) {
      case 0: // Green (Premium FitBite style)
        return const LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case 1: // Purple (Premium sleek dark purple)
        return const LinearGradient(
          colors: [Color(0xFF4A148C), Color(0xFF8E24AA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      default: // Dark Slate
        return const LinearGradient(
          colors: [Color(0xFF263238), Color(0xFF546E7A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }

  String _formatCardNumber(String number) {
    if (number.length < 16) return number;
    return '**** **** **** ${number.substring(12)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F7F1),
      appBar: AppBar(
        title: const Text('Payment Methods', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: _green))
          : Column(
              children: [
                Expanded(
                  child: _cards.isEmpty
                      ? const Center(
                          child: Text('No payment methods added yet'),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: _cards.length,
                          itemBuilder: (context, index) {
                            final card = _cards[index];
                            return Column(
                              children: [
                                // Virtual Credit Card UI
                                Container(
                                  width: double.infinity,
                                  height: 200,
                                  decoration: BoxDecoration(
                                    gradient: _getCardGradient(card['colorIndex'] ?? 0),
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.15),
                                        blurRadius: 10,
                                        offset: const Offset(0, 6),
                                      )
                                    ],
                                  ),
                                  padding: const EdgeInsets.all(24),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            card['type'] ?? 'Card',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                              fontStyle: FontStyle.italic,
                                            ),
                                          ),
                                          if (card['isDefault'] == true)
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                              decoration: BoxDecoration(
                                                color: Colors.white.withValues(alpha: 0.2),
                                                borderRadius: BorderRadius.circular(12),
                                              ),
                                              child: const Text(
                                                'DEFAULT',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                      Text(
                                        _formatCardNumber(card['number'] ?? '0000000000000000'),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 2,
                                        ),
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                'CARDHOLDER',
                                                style: TextStyle(
                                                  color: Colors.white54,
                                                  fontSize: 9,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                card['cardholder'] ?? 'Elena Rodriguez',
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                'EXPIRES',
                                                style: TextStyle(
                                                  color: Colors.white54,
                                                  fontSize: 9,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                card['expiry'] ?? '12/28',
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 8),
                                // Actions beneath Card
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    if (card['isDefault'] != true)
                                      TextButton.icon(
                                        onPressed: () => _setDefault(card['id']),
                                        icon: const Icon(Icons.check, size: 16),
                                        label: const Text('Set as Default'),
                                        style: TextButton.styleFrom(foregroundColor: _green),
                                      ),
                                    TextButton.icon(
                                      onPressed: () => _deleteCard(card['id']),
                                      icon: const Icon(Icons.delete, size: 16),
                                      label: const Text('Delete'),
                                      style: TextButton.styleFrom(foregroundColor: Colors.red),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                              ],
                            );
                          },
                        ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: _showAddCardSheet,
                      icon: const Icon(Icons.add),
                      label: const Text('Add New Card', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ),
                )
              ],
            ),
    );
  }
}
