import 'package:flutter/material.dart';

void main() => runApp(const TaskApp());

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Задание 8',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const TaskScreen(),
    );
  }
}

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  static const String example = r'''CustomScrollView(slivers: [SliverAppBar(expandedHeight: 220, flexibleSpace: FlexibleSpaceBar(background: Image.asset('assets/images/bg.jpg', fit: BoxFit.cover))), SliverList(delegate: SliverChildBuilderDelegate((_, i) => ListTile(title: Text('Строка $i')), childCount: 20))])''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Задание 8')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Text('Параллакс', style: Theme.of(context).textTheme.headlineSmall),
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
