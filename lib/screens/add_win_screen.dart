// lib/screens/add_win_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/app_provider.dart';
import '../models/win_category.dart';

class AddWinScreen extends StatefulWidget {
  const AddWinScreen({super.key});

  @override
  State<AddWinScreen> createState() => _AddWinScreenState();
}

class _AddWinScreenState extends State<AddWinScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  String? _selectedCategoryId;
  int _selectedFeelingIndex = 0;

  final List<String> _feelings = ['😊', '😄', '😍', '🥰', '😎', '😂', '🥳'];

  @override
  void initState() {
    super.initState();
    // Устанавливаем дефолтную категорию
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<AppProvider>(context, listen: false);
      if (provider.categories.isNotEmpty) {
        setState(() => _selectedCategoryId = provider.categories.first.id);
      }
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Win'),
        actions: [
          IconButton(
            onPressed: () async {
              final provider = Provider.of<AppProvider>(context, listen: false);
              if (_titleController.text.trim().isNotEmpty &&
                  _selectedCategoryId != null) {
                await provider.addWin(
                  _titleController.text.trim(),
                  _selectedCategoryId!,
                );
                Navigator.pop(context);
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Win saved! ✨')));
              }
            },
            icon: const Icon(Icons.check),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Табы
              Row(
                children: [
                  _buildTab('🏆 Win', true),
                  _buildTab('💡 Encouragement', false),
                  _buildTab('❤️ Compliment', false),
                ],
              ),

              const SizedBox(height: 24),

              // Title
              Text(
                'Title *',
                style: GoogleFonts.inter(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  hintText: 'Enter a title',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                style: GoogleFonts.inter(fontSize: 16),
              ),

              const SizedBox(height: 24),

              // Description
              Text(
                'Description',
                style: GoogleFonts.inter(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Enter a description',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                style: GoogleFonts.inter(fontSize: 16),
              ),

              const SizedBox(height: 24),

              // Feeling
              Text(
                'Feeling *',
                style: GoogleFonts.inter(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              Row(
                children: List.generate(
                  _feelings.length,
                  (index) => GestureDetector(
                    onTap: () => setState(() => _selectedFeelingIndex = index),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: index == _selectedFeelingIndex
                            ? Colors.grey[200]
                            : null,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _feelings[index],
                        style: const TextStyle(fontSize: 28),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Date
              Text(
                'Date',
                style: GoogleFonts.inter(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              ListTile(
                leading: const Icon(Icons.calendar_today),
                title: Text(
                  '${_selectedDate.month}/${_selectedDate.day}/${_selectedDate.year}',
                  style: GoogleFonts.inter(),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () async {
                  final newDate = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                  );
                  if (newDate != null) {
                    setState(() => _selectedDate = newDate);
                  }
                },
              ),

              const SizedBox(height: 24),

              // Link (опционально)
              Text(
                'Link',
                style: GoogleFonts.inter(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Optional URL',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                style: GoogleFonts.inter(fontSize: 16),
              ),

              const SizedBox(height: 32),

              // Кнопка Save
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    final provider = Provider.of<AppProvider>(
                      context,
                      listen: false,
                    );
                    if (_titleController.text.trim().isNotEmpty &&
                        _selectedCategoryId != null) {
                      await provider.addWin(
                        _titleController.text.trim(),
                        _selectedCategoryId!,
                      );
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Win saved! ✨')),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Save Win'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? Colors.deepOrange.withOpacity(0.1)
            : Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontWeight: FontWeight.w500,
          color: isSelected ? Colors.deepOrange : Colors.black87,
        ),
      ),
    );
  }
}
