import 'package:firebase_auth/firebase_auth.dart';
import 'package:fitbite/features/auth/presentation/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const _green = Color(0xFF2E7D32);

  bool _notificationsEnabled = true;
  bool _soundEnabled = true;
  bool _vibrateEnabled = false;
  bool _premiumMember = true;
  bool _darkMode = false;
  String _selectedLanguage = 'English';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _notificationsEnabled = prefs.getBool('settings_notifications') ?? true;
      _soundEnabled = prefs.getBool('settings_sound') ?? true;
      _vibrateEnabled = prefs.getBool('settings_vibrate') ?? false;
      _premiumMember = prefs.getBool('settings_premium_member') ?? true;
      _darkMode = prefs.getBool('settings_dark_mode') ?? false;
      _selectedLanguage = prefs.getString('settings_language') ?? 'English';
      _isLoading = false;
    });
  }

  Future<void> _updateSetting(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is String) {
      await prefs.setString(key, value);
    }
  }

  Future<void> _deactivateAccount() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تعطيل الحساب', textAlign: TextAlign.right),
        content: const Text(
          'هل أنت متأكد من رغبتك في تعطيل حسابك؟ سيؤدي ذلك لتسجيل الخروج ومسح بياناتك المؤقتة.',
          textAlign: TextAlign.right,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('تعطيل الحساب', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear(); // Clear local app storage simulation
      await FirebaseAuth.instance.signOut();

      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const FitBiteLoginScreen()),
        (route) => false,
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم تعطيل الحساب وتسجيل الخروج بنجاح'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final isEmailVerified = user?.emailVerified ?? false;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F7F1),
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: _green))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // SECTION: PREMIUM MEMBERSHIP
                const Text(
                  'MEMBERSHIP',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1),
                ),
                const SizedBox(height: 8),
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: SwitchListTile(
                    title: const Text('Premium Membership', style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text('Unlock special recipes & diet analytics'),
                    activeThumbColor: _green,
                    value: _premiumMember,
                    onChanged: (val) {
                      setState(() {
                        _premiumMember = val;
                      });
                      _updateSetting('settings_premium_member', val);
                    },
                  ),
                ),
                const SizedBox(height: 16),

                // SECTION: APP PREFERENCES
                const Text(
                  'APP PREFERENCES',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1),
                ),
                const SizedBox(height: 8),
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    children: [
                      // Language
                      ListTile(
                        title: const Text('Language'),
                        trailing: DropdownButton<String>(
                          value: _selectedLanguage,
                          underline: const SizedBox(),
                          icon: const Icon(Icons.arrow_drop_down, color: _green),
                          items: <String>['English', 'العربية'].map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (newValue) {
                            if (newValue != null) {
                              setState(() {
                                _selectedLanguage = newValue;
                              });
                              _updateSetting('settings_language', newValue);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Language changed to $newValue'),
                                  backgroundColor: _green,
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                      const Divider(height: 1),
                      // Dark Mode
                      SwitchListTile(
                        title: const Text('Dark Mode (Mock)'),
                        subtitle: const Text('Change display appearance'),
                        activeThumbColor: _green,
                        value: _darkMode,
                        onChanged: (val) {
                          setState(() {
                            _darkMode = val;
                          });
                          _updateSetting('settings_dark_mode', val);
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // SECTION: NOTIFICATIONS
                const Text(
                  'NOTIFICATIONS',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1),
                ),
                const SizedBox(height: 8),
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: const Text('Push Notifications'),
                        activeThumbColor: _green,
                        value: _notificationsEnabled,
                        onChanged: (val) {
                          setState(() {
                            _notificationsEnabled = val;
                          });
                          _updateSetting('settings_notifications', val);
                        },
                      ),
                      if (_notificationsEnabled) ...[
                        const Divider(height: 1),
                        SwitchListTile(
                          title: const Text('Notification Sound'),
                          activeThumbColor: _green,
                          value: _soundEnabled,
                          onChanged: (val) {
                            setState(() {
                              _soundEnabled = val;
                            });
                            _updateSetting('settings_sound', val);
                          },
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          title: const Text('Vibration'),
                          activeThumbColor: _green,
                          value: _vibrateEnabled,
                          onChanged: (val) {
                            setState(() {
                              _vibrateEnabled = val;
                            });
                            _updateSetting('settings_vibrate', val);
                          },
                        ),
                      ]
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // SECTION: ACCOUNT AND SECURITY
                const Text(
                  'SECURITY & ACCOUNT',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1),
                ),
                const SizedBox(height: 8),
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    children: [
                      ListTile(
                        title: const Text('Email Verification Status'),
                        subtitle: Text(
                          isEmailVerified ? 'Verified' : 'Unverified (Tap to verify)',
                          style: TextStyle(
                            color: isEmailVerified ? Colors.green : Colors.orange,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        trailing: Icon(
                          isEmailVerified ? Icons.verified : Icons.warning_amber_rounded,
                          color: isEmailVerified ? Colors.green : Colors.orange,
                        ),
                        onTap: isEmailVerified
                            ? null
                            : () async {
                                try {
                                  await user?.sendEmailVerification();
                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('تم إرسال رابط التحقق إلى بريدك الإلكتروني!'),
                                      backgroundColor: _green,
                                    ),
                                  );
                                } catch (e) {
                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('خطأ أثناء إرسال البريد: $e'), backgroundColor: Colors.red),
                                  );
                                }
                              },
                      ),
                      const Divider(height: 1),
                      ListTile(
                        title: const Text('Deactivate Account', style: TextStyle(color: Colors.red)),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.red),
                        onTap: _deactivateAccount,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
    );
  }
}
