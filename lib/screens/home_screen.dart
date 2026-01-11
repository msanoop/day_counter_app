import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/counter_provider.dart';
import '../providers/theme_provider.dart';
import '../models/day_counter.dart';
import 'add_counter_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Day Counters'),
        centerTitle: true,
        actions: [
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return IconButton(
                icon: Icon(
                  themeProvider.themeMode == ThemeMode.dark
                      ? Icons.light_mode
                      : Icons.dark_mode,
                ),
                onPressed: () {
                  themeProvider.toggleTheme(
                    themeProvider.themeMode != ThemeMode.dark,
                  );
                },
              );
            },
          ),
        ],
      ),
      body: Consumer<CounterProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.counters.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.calendar_today,
                    size: 64,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No counters yet',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  const Text('Tap + to add one'),
                ],
              ),
            );
          }
          return ListView.builder(
            itemCount: provider.counters.length,
            padding: const EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final counter = provider.counters[index];
              return _CounterCard(counter: counter);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddCounterScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _CounterCard extends StatelessWidget {
  final DayCounter counter;

  const _CounterCard({required this.counter});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    counter.title,
                    style: Theme.of(context).textTheme.titleMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'delete') {
                      context.read<CounterProvider>().deleteCounter(counter.id);
                    } else if (value == 'reset') {
                      context.read<CounterProvider>().resetCounter(counter.id);
                    }
                  },
                  itemBuilder: (BuildContext context) {
                    return [
                      const PopupMenuItem<String>(
                        value: 'reset',
                        child: Row(
                          children: [
                            Icon(Icons.refresh, color: Colors.orange),
                            SizedBox(width: 8),
                            Text('Reset'),
                          ],
                        ),
                      ),
                      const PopupMenuItem<String>(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(Icons.delete, color: Colors.red),
                            SizedBox(width: 8),
                            Text('Delete'),
                          ],
                        ),
                      ),
                    ];
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              '${counter.daysCount}',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const Text(
              'Days',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            // "Add Day" button simulation (decrementing start date)
            OutlinedButton.icon(
              onPressed: () {
                context.read<CounterProvider>().incrementCounter(counter.id);
              },
              icon: const Icon(Icons.add),
              label: const Text('Add Day'),
            ),
          ],
        ),
      ),
    );
  }
}
