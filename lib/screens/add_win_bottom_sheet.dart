import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';

class AddWinBottomSheet extends StatefulWidget {
  const AddWinBottomSheet({super.key});

  @override
  State<AddWinBottomSheet> createState() => _AddWinBottomSheetState();
}

class _AddWinBottomSheetState extends State<AddWinBottomSheet> {
  final _controller = TextEditingController();
  String? _categoryId;

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _controller,
                  autofocus: true,
                  decoration: const InputDecoration(
                    hintText: 'What was your win?',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 56,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: provider.categories.length,
                    itemBuilder: (_, i) {
                      final c = provider.categories[i];
                      final selected = _categoryId == c.id;
                      return GestureDetector(
                        onTap: () => setState(() => _categoryId = c.id),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 6),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: selected
                                ? Color(
                                    int.parse(
                                      c.color.replaceFirst('#', '0xFF'),
                                    ),
                                  )
                                : Colors.grey[200],
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Text(c.icon),
                              const SizedBox(width: 6),
                              Text(
                                c.title,
                                style: TextStyle(
                                  color: selected ? Colors.white : Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed:
                        _controller.text.isNotEmpty && _categoryId != null
                        ? () {
                            provider.addWin(
                              _controller.text.trim(),
                              _categoryId!,
                            );
                            Navigator.pop(context);
                          }
                        : null,
                    child: const Text('Save'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
