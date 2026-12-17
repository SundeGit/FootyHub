import 'package:flutter/material.dart';
import '../../consts/app_colors.dart';
import '../../consts/game_rules.dart';

class AdminQuizFormScreen extends StatefulWidget {
  const AdminQuizFormScreen({super.key});

  @override
  State<AdminQuizFormScreen> createState() => _AdminQuizFormScreenState();
}

class _AdminQuizFormScreenState extends State<AdminQuizFormScreen> {
  DateTime? _date;

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) setState(() => _date = picked);
  }

  String get _dateText => _date == null
      ? 'Izaberi datum'
      : '${_date!.year}-${_date!.month.toString().padLeft(2, '0')}-'
          '${_date!.day.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Novi kviz')),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              OutlinedButton.icon(
                onPressed: _pickDate,
                icon: const Icon(Icons.calendar_today),
                label: Text(_dateText),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  foregroundColor: AppColors.white,
                  side: const BorderSide(color: AppColors.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              for (final level in GameRules.levels)
                Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Nivo $level  •  traži se $level, '
                          '${GameRules.pointsForLevel(level)} poena po igraču',
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const TextField(
                          decoration: InputDecoration(
                            hintText: 'Tekst pitanja',
                          ),
                        ),
                        const SizedBox(height: 12),
                        const TextField(
                          minLines: 3,
                          maxLines: 6,
                          decoration: InputDecoration(
                            hintText: 'Tačni igrači (jedan po redu)',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () {
                  
                },
                child: const Text('Sačuvaj kviz'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}