import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool darkMode = false;
  bool notifications = true;
  bool sound = false;
  bool pinkTheme = true;

  Widget _buildToggle(
    String icon,
    String label,
    bool value,
    Function(bool) onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.shade50,
            blurRadius: 6,
          ),
        ],
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Switch(
  value: value,
  onChanged: onChanged,
  activeTrackColor: const Color(0xFFF48FB1),
  activeThumbColor: Colors.white,
  inactiveThumbColor: Colors.white,
  inactiveTrackColor: Colors.grey.shade300,
),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Color(0xFFE91E8C),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF0F5),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF48FB1),
          title: const Text(
            'الإعدادات ⚙️',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // بطاقة المعلومات
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFF8BBD0)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.shade50,
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Text('🧕', style: TextStyle(fontSize: 44)),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'أذكاري 🌸',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFC2185B),
                          ),
                        ),
                        Text(
                          'النسخة 1.0.0',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              _sectionTitle('🎨 التخصيص'),
              _buildToggle(
                '🌙',
                'الوضع الداكن',
                darkMode,
                (v) => setState(() => darkMode = v),
              ),
              _buildToggle(
                '🌸',
                'اللون الوردي',
                pinkTheme,
                (v) => setState(() => pinkTheme = v),
              ),

              _sectionTitle('🔔 الإشعارات'),
              _buildToggle(
                '🔔',
                'التنبيهات',
                notifications,
                (v) => setState(() => notifications = v),
              ),

              _sectionTitle('ℹ️ حول التطبيق'),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.shade50,
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Text('❤️', style: TextStyle(fontSize: 22)),
                      title: const Text('قيّمي التطبيق'),
                      trailing: const Icon(
                        Icons.arrow_back_ios,
                        size: 14,
                        color: Color(0xFFF48FB1),
                      ),
                      onTap: () {},
                    ),
                    Divider(height: 1, color: Colors.pink.shade50),
                    ListTile(
                      leading: const Text('📤', style: TextStyle(fontSize: 22)),
                      title: const Text('مشاركة التطبيق'),
                      trailing: const Icon(
                        Icons.arrow_back_ios,
                        size: 14,
                        color: Color(0xFFF48FB1),
                      ),
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              Center(
                child: Text(
                  '﷽',
                  style: TextStyle(
                    color: Colors.pink.shade300,
                    fontSize: 22,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}