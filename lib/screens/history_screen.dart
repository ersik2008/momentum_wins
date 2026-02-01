// lib/screens/history_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/app_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("History"),
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          final wins = provider.wins..sort((a, b) => b.winDate.compareTo(a.winDate));
          final categories = provider.categories;

          return ListView.builder(
            itemCount: wins.length,
            itemBuilder: (context, index) {
              final win = wins[index];
              final category = categories.firstWhere(
                (c) => c.id == win.categoryId,
                orElse: () => categories.first,
              );

              return Card(
                child: ListTile(
                  leading: Icon(
                    IconData(int.parse(category.icon.replaceFirst('0x', ''), radix: 16)),
                    color: Color(int.parse(category.color.replaceFirst('#', '0xFF'))),
                  ),
                  title: Text(win.text),
                  subtitle: Text('${win.winDate.day}/${win.winDate.month}/${win.winDate.year}'),
                  trailing: Text(category.title),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

