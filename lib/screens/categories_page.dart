import 'package:flutter/material.dart';

import 'notification_time_page.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  final List<String> categories = [
    'العلوم',
    'التقنية',
    'التاريخ',
    'الفضاء',
    'الفنون',
    'الأدب',
  ];

  final Set<String> selectedCategories = {};

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F2EC),
        appBar: AppBar(
          title: const Text('اختر اهتماماتك'),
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
              padding: const EdgeInsets.all(24),
              children: [
                const Text(
                  'وش تحب تتعلّم؟',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF403333),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'تقدر تختار أكثر من اهتمام.',
                  style: TextStyle(fontSize: 16, color: Color(0xFF756D69)),
                ),
                const SizedBox(height: 24),

                for (final category in categories)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Material(
                      color: selectedCategories.contains(category)
                          ? const Color(0xFFECDDDD)
                          : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(
                          color: selectedCategories.contains(category)
                              ? const Color(0xFF403333)
                              : const Color(0xFFDFD3CC),
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: CheckboxListTile(
                        title: Text(
                          category,
                          style: const TextStyle(
                            color: Color(0xFF403333),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        value: selectedCategories.contains(category),
                        activeColor: const Color(0xFF403333),
                        onChanged: (isSelected) {
                          setState(() {
                            if (isSelected == true) {
                              selectedCategories.add(category);
                            } else {
                              selectedCategories.remove(category);
                            }
                          });
                        },
                      ),
                    ),
                  ),

                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: selectedCategories.isEmpty
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => NotificationTimePage(
                                selectedCategories: selectedCategories.toList(),
                              ),
                            ),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF403333),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text('متابعة', style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
