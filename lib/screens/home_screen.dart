import 'package:flutter/material.dart';
import '../data/azkar_data.dart';
import 'azkar_screen.dart';
import 'tasbeeh_screen.dart';
import 'settings_screen.dart';
import 'ruqyah_screen.dart';
import 'adiya_screen.dart';
import 'asmaa_screen.dart';
import 'salat_screen.dart';
import 'azkar_sabah_screen.dart';
import 'azkar_masa_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'صباح الخير ☀️';
    if (h < 17) return 'مساء النور 🌤️';
    return 'مساء الخير 🌙';
  }

  @override
  Widget build(BuildContext context) {
    final sections = [
      {
        'title': 'أذكار الصباح',
        'icon': '🌅',
        'screen': const AzkarSabahScreen(),
      },
      {
        'title': 'أذكار المساء',
        'icon': '🌙',
        'screen': const AzkarMasaScreen(),
      },
      {
        'title': 'الأذكار',
        'icon': '🕌',
        'screen': AzkarScreen(
          title: 'الأذكار',
          initialAzkar: azkarSabah,
          storageKey: 'azkar_general',
        ),
      },
      {
        'title': 'الأدعية',
        'icon': '🤲',
        'screen': AdiyaScreen(),
      },
      {
        'title': 'أسماء الله',
        'icon': '✨',
        'screen': AsmaaScreen(),
      },
      {
        'title': 'الرقية الشرعية',
        'icon': '🛡',
        'screen': RuqyahScreen(),
      },
      {
        'title': 'الصلاة',
        'icon': '🙏',
        'screen': SalatScreen(),
      },
      {
        'title': 'المسبحة',
        'icon': '📿',
        'screen': TasbeehScreen(),
      },
      {
        'title': 'الإعدادات',
        'icon': '⚙️',
        'screen': SettingsScreen(),
      },
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF0F5),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF48FB1),
          title: const Text(
            'أذكاري 🌸',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // بطاقة الترحيب
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.shade100,
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Text('🧕', style: TextStyle(fontSize: 44)),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'السلام عليكم 🌷',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFC2185B),
                          ),
                        ),
                        Text(
                          _greeting(),
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // الشبكة
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1,
                  ),
                  itemCount: sections.length,
                  itemBuilder: (ctx, i) {
                    return GestureDetector(
                      onTap: () => Navigator.push(
                        ctx,
                        MaterialPageRoute(
                          builder: (_) => sections[i]['screen'] as Widget,
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: const Color(0xFFF8BBD0)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.pink.shade50,
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              sections[i]['icon'] as String,
                              style: const TextStyle(fontSize: 40),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              sections[i]['title'] as String,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFC2185B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}