import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen>
    with SingleTickerProviderStateMixin {
  int count = 0;
  int target = 33;
  String selected = 'سبحان الله';
  late AnimationController _ctrl;
  late Animation<double> _scale;

  final List<Map<String, dynamic>> azkarList = [
    {'text': 'سبحان الله', 'target': 33},
    {'text': 'الحمد لله', 'target': 33},
    {'text': 'الله أكبر', 'target': 33},
    {'text': 'لا إله إلا الله', 'target': 100},
    {'text': 'سبحان الله وبحمده', 'target': 100},
    {'text': 'سبحان الله العظيم', 'target': 100},
    {'text': 'أستغفر الله', 'target': 70},
    {'text': 'لا حول ولا قوة إلا بالله', 'target': 33},
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scale = Tween(begin: 1.0, end: 0.88).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  Future<void> _tap() async {
    if (count >= target) return;
    setState(() => count++);
    HapticFeedback.lightImpact();
    await _ctrl.forward();
    await _ctrl.reverse();
    if (count >= target) _showDone();
  }

  void _showDone() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text('🌸', style: TextStyle(fontSize: 52)),
            SizedBox(height: 10),
            Text(
              'أحسنتِ!\nاكتملت التسبيحة',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFFC2185B),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'جزاكِ الله خيراً 🌹',
              style: TextStyle(color: Color(0xFFF48FB1)),
            ),
          ),
        ],
      ),
    );
  }

  void _showPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'اختاري الذكر',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFC2185B),
                ),
              ),
              const SizedBox(height: 12),
              ...azkarList.map(
                (z) => ListTile(
                  title: Text(
                    z['text'],
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.pink.shade50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${z['target']} مرة',
                      style: const TextStyle(
                        color: Color(0xFFF48FB1),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  selected: selected == z['text'],
                  selectedTileColor: Colors.pink.shade50,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  onTap: () {
                    setState(() {
                      selected = z['text'];
                      target = z['target'];
                      count = 0;
                    });
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = target > 0 ? count / target : 0.0;
    final done = count >= target;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF0F5),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF48FB1),
          title: const Text(
            'المسبحة الإلكترونية 📿',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // اختيار الذكر
              GestureDetector(
                onTap: _showPicker,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 40),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFF8BBD0),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.pink.shade50,
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        selected,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFC2185B),
                        ),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_down,
                        color: Color(0xFFF48FB1),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 44),
              // الدائرة
              ScaleTransition(
                scale: _scale,
                child: GestureDetector(
                  onTap: _tap,
                  child: Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.pink.shade200,
                          blurRadius: 30,
                          offset: const Offset(8, 8),
                        ),
                        const BoxShadow(
                          color: Colors.white,
                          blurRadius: 30,
                          offset: Offset(-8, -8),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$count',
                          style: const TextStyle(
                            fontSize: 58,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFC2185B),
                          ),
                        ),
                        Text(
                          'من $target',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFFF48FB1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              // شريط التقدم
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.pink.shade50,
                        valueColor: const AlwaysStoppedAnimation(
                          Color(0xFFF48FB1),
                        ),
                        minHeight: 10,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      done
                          ? '✅ اكتملت التسبيحة!'
                          : '${(progress * 100).toInt()}%',
                      style: TextStyle(
                        color: done
                            ? const Color(0xFFC2185B)
                            : Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 34),
              // زر التسبيح
              GestureDetector(
                onTap: _tap,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: 180,
                  height: 56,
                  decoration: BoxDecoration(
                    color: done
                        ? Colors.grey.shade300
                        : const Color(0xFFF48FB1),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: done
                        ? []
                        : [
                            BoxShadow(
                              color: Colors.pink.shade200,
                              blurRadius: 14,
                              offset: const Offset(0, 6),
                            ),
                          ],
                  ),
                  child: Center(
                    child: Text(
                      done ? '✓ اكتمل' : 'اضغطي للتسبيح',
                      style: TextStyle(
                        color: done ? Colors.grey : Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // زر إعادة التعيين
              TextButton.icon(
                onPressed: () => setState(() => count = 0),
                icon: const Icon(
                  Icons.refresh,
                  color: Color(0xFFF48FB1),
                  size: 20,
                ),
                label: const Text(
                  'إعادة تعيين',
                  style: TextStyle(
                    color: Color(0xFFC2185B),
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}