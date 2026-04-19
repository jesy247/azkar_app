import 'package:flutter/material.dart';
import '../data/azkar_data.dart';

class SalatScreen extends StatelessWidget {
  const SalatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF0F5),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF48FB1),
          title: const Text('أذكار ومواعيد الصلاة',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // مواقيت الصلاة
              const Text('🕌 مواقيت الصلاة',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFC2185B))),
              const SizedBox(height: 10),
              ...salatMawaqeet.map((s) => Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.pink.shade50, blurRadius: 8)
                      ],
                    ),
                    child: Row(
                      children: [
                        Text(s['icon']!,
                            style: const TextStyle(fontSize: 28)),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s['name']!,
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFC2185B))),
                              Text(s['time']!,
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey.shade500)),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8BBD0),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(s['rakaat']!,
                              style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFFC2185B),
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  )),

              const SizedBox(height: 20),

              // أذكار الصلاة
              const Text('📿 أذكار ما بعد الصلاة',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFC2185B))),
              const SizedBox(height: 10),
              ...salatAzkar.map((z) => Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: const Border(
                          right: BorderSide(
                              color: Color(0xFFF48FB1), width: 4)),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.pink.shade50, blurRadius: 8)
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(z['title']!,
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFC2185B))),
                        const SizedBox(height: 8),
                        Text(z['text']!,
                            style: const TextStyle(
                                fontSize: 14, height: 1.8)),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.pink.shade50,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(z['count']!,
                              style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFFE91E8C))),
                        ),
                      ],
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}