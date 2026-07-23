import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  static const _green = Color(0xFF2E7D32);

  final List<Map<String, dynamic>> _orders = [
    {
      'id': 'FB-8291',
      'date': '22 July 2026',
      'total': 24.50,
      'status': 'Delivered',
      'items': [
        {'name': 'Salmon Salad Bowl', 'qty': 1, 'price': 18.50},
        {'name': 'Avocado Keto Shake', 'qty': 1, 'price': 6.00},
      ],
      'address': 'Cairo, Maadi, St. 15, Apt 4B',
      'payment': 'Visa ending in 4242'
    },
    {
      'id': 'FB-7164',
      'date': '15 July 2026',
      'total': 18.00,
      'status': 'Delivered',
      'items': [
        {'name': 'Keto Beef Burger (Lettuce wrap)', 'qty': 1, 'price': 14.50},
        {'name': 'Watermelon Fresh Juice', 'qty': 1, 'price': 3.50},
      ],
      'address': 'Cairo, New Cairo, Villa 12, Area 3',
      'payment': 'Mastercard ending in 8888'
    },
    {
      'id': 'FB-6012',
      'date': '02 July 2026',
      'total': 31.20,
      'status': 'Delivered',
      'items': [
        {'name': 'Quinoa Protein Power Bowl', 'qty': 1, 'price': 22.00},
        {'name': 'Green Detox Smoothie', 'qty': 1, 'price': 9.20},
      ],
      'address': 'Giza, Dokki, 5 El-Sadat St.',
      'payment': 'Cash on Delivery'
    }
  ];

  Future<void> _handleReorder(Map<String, dynamic> order) async {
    final prefs = await SharedPreferences.getInstance();
    int currentMeals = prefs.getInt('profile_meals_tracked') ?? 42;
    // Simulate ordering: increase meals tracked by the number of items in this order
    int newMeals = currentMeals + (order['items'] as List).length;
    await prefs.setInt('profile_meals_tracked', newMeals);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: _green,
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'تمت إعادة الطلب بنجاح! تم إضافة ${(order['items'] as List).length} وجبة لملفك الشخصي.',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showOrderDetails(Map<String, dynamic> order) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Order #${order['id']}',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  )
                ],
              ),
              const Divider(),
              const SizedBox(height: 8),
              const Text(
                'Items:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              ... (order['items'] as List).map((item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${item['qty']}x ${item['name']}', style: TextStyle(color: Colors.grey.shade800)),
                    Text('\$${(item['price'] * item['qty']).toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
              )),
              const SizedBox(height: 12),
              const Divider(),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Delivery Address:', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(order['address']),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Payment Method:', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(order['payment']),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Price:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '\$${order['total'].toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _green),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _handleReorder(order);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Re-order This Meal', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F7F1),
      appBar: AppBar(
        title: const Text('Order History', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: _orders.isEmpty
          ? const Center(
              child: Text('No orders found'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _orders.length,
              itemBuilder: (context, index) {
                final order = _orders[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 2,
                  child: InkWell(
                    onTap: () => _showOrderDetails(order),
                    borderRadius: BorderRadius.circular(16),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Order #${order['id']}',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: _green.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  'Delivered',
                                  style: TextStyle(color: _green, fontWeight: FontWeight.bold, fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(order['date'], style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                          const SizedBox(height: 12),
                          Text(
                            (order['items'] as List).map((i) => '${i['qty']}x ${i['name']}').join(', '),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 14),
                          ),
                          const SizedBox(height: 12),
                          const Divider(),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '\$${order['total'].toStringAsFixed(2)}',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: _green),
                              ),
                              TextButton.icon(
                                onPressed: () => _handleReorder(order),
                                icon: const Icon(Icons.refresh, size: 18),
                                label: const Text('Re-order'),
                                style: TextButton.styleFrom(
                                  foregroundColor: _green,
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
