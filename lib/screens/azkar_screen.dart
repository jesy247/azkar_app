import 'package:flutter/material.dart';
import '../models/zekr_model.dart';

class AzkarScreen extends StatefulWidget {
  final String title;
  final List<ZekrModel> initialAzkar;

  const AzkarScreen({
    super.key,
    required this.title,
    required this.initialAzkar,
  });

  @override
  State<AzkarScreen> createState() => _AzkarScreenState();
}

class _AzkarScreenState extends State<AzkarScreen> {
  late List<ZekrModel> azkar;
  final _textCtrl = TextEditingController();
  final _countCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    azkar = List.from(widget.initialAzkar);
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
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(mainAxisSize: MainAxisSize.min, children: const [
          Text('🌸', style: TextStyle(fontSize: 50)),
          SizedBox(height: 10),
          Text('أحسنتِ!\nاكتملت التسبيحة',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFC2185B))),
        ]),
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

  void _addZekr() {
    _textCtrl.clear();
    _countCtrl.clear();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          top: 24, left: 20, right: 20,
        ),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 16),
            const Text('إضافة ذكر جديد 🌸',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFC2185B))),
            const SizedBox(height: 16),
            TextField(
              controller: _textCtrl,
              textDirection: TextDirection.rtl,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'اكتبي نص الذكر...',
                hintTextDirection: TextDirection.rtl,
                filled: true,
                fillColor: Colors.pink.shade50,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFF48FB1), width: 2)),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _countCtrl,
              keyboardType: TextInputType.number,
              textDirection: TextDirection.rtl,
              decoration: InputDecoration(
                hintText: 'عدد التكرار (مثلاً: 33)',
                hintTextDirection: TextDirection.rtl,
                filled: true,
                fillColor: Colors.pink.shade50,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFF48FB1), width: 2)),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_textCtrl.text.isNotEmpty) {
                    final count = int.tryParse(_countCtrl.text) ?? 1;
                    setState(() {
                      azkar.add(ZekrModel(
                        text: _textCtrl.text,
                        count: '$count مرة',
                        targetCount: count,
                      ));
                    });
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF48FB1),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('إضافة الذكر',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _textCtrl.dispose();
    _countCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF0F5),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF48FB1),
          title: Text(widget.title,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _addZekr,
          backgroundColor: const Color(0xFFF48FB1),
          icon: const Icon(Icons.add, color: Colors.white),
          label: const Text('إضافة ذكر', style: TextStyle(color: Colors.white)),
        ),
        body: azkar.isEmpty
            ? Center(
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Text('🌸', style: TextStyle(fontSize: 60)),
                  const SizedBox(height: 16),
                  const Text('لا يوجد أذكار بعد',
                      style: TextStyle(fontSize: 18, color: Color(0xFFC2185B), fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('اضغطي + لإضافة ذكر جديد',
                      style: TextStyle(color: Colors.grey.shade500)),
                ]),
              )
            : ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                itemCount: azkar.length,
                itemBuilder: (_, i) {
                  final z = azkar[i];
                  final done = z.currentCount >= z.targetCount;
                  final progress = z.targetCount > 0 ? z.currentCount / z.targetCount : 0.0;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    decoration: BoxDecoration(
                      color: done ? const Color(0xFFFCE4EC) : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border(
                          right: BorderSide(
                              color: done ? const Color(0xFFE91E8C) : const Color(0xFFF48FB1),
                              width: 5)),
                      boxShadow: [BoxShadow(color: Colors.pink.shade50, blurRadius: 10, offset: const Offset(0, 4))],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(z.text,
                            style: const TextStyle(fontSize: 16, height: 1.9, fontWeight: FontWeight.w600)),
                        if (z.translation != null) ...[
                          const SizedBox(height: 4),
                          Text(z.translation!,
                              style: TextStyle(fontSize: 12, color: Colors.grey.shade500, fontStyle: FontStyle.italic)),
                        ],
                        const SizedBox(height: 14),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: progress,
                            backgroundColor: Colors.pink.shade50,
                            valueColor: const AlwaysStoppedAnimation(Color(0xFFF48FB1)),
                            minHeight: 8,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                                color: Colors.pink.shade50,
                                borderRadius: BorderRadius.circular(10)),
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
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: const Color(0xFFF8BBD0))),
                                child: const Text('إعادة',
                                    style: TextStyle(fontSize: 12, color: Color(0xFFC2185B))),
                              ),
                            ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: done ? null : () => _increment(i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                              decoration: BoxDecoration(
                                color: done ? Colors.grey.shade200 : const Color(0xFFF48FB1),
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: done ? [] : [
                                  BoxShadow(color: Colors.pink.shade200, blurRadius: 8, offset: const Offset(0, 3))
                                ],
                              ),
                              child: Text(
                                done ? '✓ اكتمل' : 'اضغطي',
                                style: TextStyle(
                                    color: done ? Colors.grey : Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14),
                              ),
                            ),
                          ),
                        ]),
                      ]),
                    ),
                  );
                },
              ),
      ),
    );
  }
}