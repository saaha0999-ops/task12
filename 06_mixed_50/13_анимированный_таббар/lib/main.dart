import 'package:flutter/material.dart';

void main() => runApp(const TaskApp());

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Задание 13',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const TaskScreen(),
    );
  }
}

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  static const String example = r'''NavigationBar(selectedIndex: selected, onDestinationSelected: (v) => setState(() => selected = v), destinations: const [NavigationDestination(icon: Icon(Icons.home), label: 'Главная'), NavigationDestination(icon: Icon(Icons.person), label: 'Профиль')])''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Задание 13')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Text('Анимированный таббар', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            const Text('Пример реализации ключевого приема Flutter:'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: SelectableText(example, style: const TextStyle(fontFamily: 'monospace')),
            ),
            const SizedBox(height: 16),
            const Text('Примечание: это демонстрационный шаблон. Для запуска реального ресурса добавьте указанные файлы в assets/ и зависимости из README.md.'),
          ],
        ),
      ),
    );
  }
}
