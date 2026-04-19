import 'package:flutter/material.dart';
import '../data/azkar_data.dart';
import '../models/zekr_model.dart';

class AzkarSabahScreen extends StatefulWidget {
  const AzkarSabahScreen({super.key});

  @override
  State<AzkarSabahScreen> createState() => _AzkarSabahScreenState();
}

class _AzkarSabahScreenState extends State<AzkarSabahScreen> {
  late List<ZekrModel> azkar;

  @override
  void initState() {
    super.initState();
    azkar = List.from(azkarSabah);
  }

  void _increment(int i) {
    setState(() {
      if (azkar[i].currentCount < azkar[i].targetCount) {
        azkar[i].currentCount++;
      }
    });
    if (azkar[i].currentCount >= azkar[i].targetCount) _showDone();
  }

  void _reset(int i) => setState(() => azkar[i].currentCount = 0);

  void _showDone() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('أحسنتِ! 🌹'),
        content: const Text('تم إكمال الذكر بنجاح'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('جزاكِ الله خيراً 🌹',
                style: TextStyle(color: Color(0xFFF48FB1))),
          ),
        ],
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
            'أذكار الصباح',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: azkar.length,
          itemBuilder: (ctx, i) {
            final z = azkar[i];
            final done = z.currentCount >= z.targetCount;
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: done ? Colors.grey.shade300 : const Color(0xFFF8BBD0),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.shade50,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          z.text,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.8,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.pink.shade50,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text('${z.currentCount} / ${z.targetCount}',
                            style: const TextStyle(
                                color: Color(0xFFE91E8C),
                                fontWeight: FontWeight.bold,
                                fontSize: 14)),
                      ),
                      const Spacer(),
                      if (z.currentCount > 0)
                        GestureDetector(
                          onTap: () => _reset(i),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.refresh, size: 20),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _increment(i),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: done ? Colors.grey.shade300 : const Color(0xFFF48FB1),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(
                        done ? '✓ اكتمل' : 'اضغطي',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
