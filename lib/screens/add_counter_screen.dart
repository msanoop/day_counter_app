import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/counter_provider.dart';

class AddCounterScreen extends StatefulWidget {
  const AddCounterScreen({super.key});

  @override
  State<AddCounterScreen> createState() => _AddCounterScreenState();
}

class _AddCounterScreenState extends State<AddCounterScreen> {
  final _titleController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _saveCounter() {
    if (_titleController.text.isNotEmpty) {
      context.read<CounterProvider>().addCounter(_titleController.text);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Counter'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Event Title',
                hintText: 'e.g., Days since vacation',
                border: OutlineInputBorder(),
              ),
              autofocus: true,
              textCapitalization: TextCapitalization.sentences,
              onSubmitted: (_) => _saveCounter(),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _saveCounter,
                child: const Text('Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
