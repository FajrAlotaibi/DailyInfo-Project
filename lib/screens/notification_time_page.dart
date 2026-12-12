import 'package:flutter/material.dart';

class NotificationTimePage extends StatefulWidget {
  const NotificationTimePage({super.key, required this.selectedCategories});

  final List<String> selectedCategories;

  @override
  State<NotificationTimePage> createState() => _NotificationTimePageState();
}

class _NotificationTimePageState extends State<NotificationTimePage> {
  TimeOfDay? selectedTime;

  Future<void> chooseTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
      helpText: 'اختر الوقت المناسب لك',
      cancelText: 'إلغاء',
      confirmText: 'تأكيد',
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF403333),
                primary: const Color(0xFF403333),
                surface: const Color(0xFFF7F2EC),
              ),
            ),
            child: child!,
          ),
        );
      },
    );

    if (!mounted || time == null) return;

    setState(() {
      selectedTime = time;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F2EC),
        appBar: AppBar(
          title: const Text('وقتك المفضّل'),
          backgroundColor: const Color(0xFF403333),
          foregroundColor: Colors.white,
          centerTitle: true,
          leading: IconButton(
            icon: const BackButtonIcon(),
            tooltip: 'رجوع',
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.all(24),
              children: [
                const Icon(Icons.schedule, size: 48, color: Color(0xFF403333)),
                const SizedBox(height: 20),
                const Text(
                  'متى يناسبك تتعلّم؟',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF403333),
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'اهتماماتك المختارة',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF403333),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final category in widget.selectedCategories)
                      Chip(
                        label: Text(category),
                        backgroundColor: const Color(0xFFECDDDD),
                        side: BorderSide.none,
                      ),
                  ],
                ),
                const SizedBox(height: 28),
                ElevatedButton.icon(
                  onPressed: chooseTime,
                  icon: const Icon(Icons.access_time),
                  label: Text(
                    selectedTime == null
                        ? 'اختيار الوقت'
                        : selectedTime!.format(context),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF403333),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF403333),
                  ),
                  child: const Text('تعديل الاهتمامات'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
