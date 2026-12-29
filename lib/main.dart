import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final data = await rootBundle.loadString('assets/debate_motions.json');
  final items = jsonDecode(data)['items'] as List;
  runApp(DebateKit(items.cast<Map<String, dynamic>>()));
}

const labels = {
  'uz': ['Boshlangʻich', 'Oʻrta', 'Murakkab', 'Oldingi', 'Keyingi'],
  'ru': ['Начальный', 'Средний', 'Сложный', 'Назад', 'Далее'],
  'en': ['Starter', 'Intermediate', 'Advanced', 'Previous', 'Next'],
};
const levels = ['starter', 'intermediate', 'advanced'];

class DebateKit extends StatefulWidget {
  const DebateKit(this.items, {super.key});
  final List<Map<String, dynamic>> items;

  @override
  State<DebateKit> createState() => _DebateKitState();
}

class _DebateKitState extends State<DebateKit> {
  String language = 'uz';
  int level = 0;
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final deck = widget.items
        .where((item) => item['difficulty'] == levels[level])
        .toList();
    final words = labels[language]!;
    final theme = ThemeData(colorSchemeSeed: const Color(0xff006652));
    return MaterialApp(
      title: 'UYDC Debate Kit',
      debugShowCheckedModeBanner: false,
      theme: theme,
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'UYDC Debate Kit',
                      style: theme.textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 24),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'uz', label: Text('Oʻzbekcha')),
                        ButtonSegment(value: 'ru', label: Text('Русский')),
                        ButtonSegment(value: 'en', label: Text('English')),
                      ],
                      showSelectedIcon: false,
                      selected: {language},
                      onSelectionChanged: (choice) =>
                          setState(() => language = choice.single),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<int>(
                      initialValue: level,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        for (int i = 0; i < levels.length; i++)
                          DropdownMenuItem(value: i, child: Text(words[i])),
                      ],
                      onChanged: (value) => setState(() {
                        level = value!;
                        index = 0;
                      }),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      '${index + 1} / ${deck.length}',
                      style: theme.textTheme.labelLarge,
                    ),
                    const SizedBox(height: 8),
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        deck[index]['motion'][language],
                        style: theme.textTheme.headlineSmall,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton(
                          onPressed: () =>
                              setState(() => index = (index - 1) % deck.length),
                          child: Text(words[3]),
                        ),
                        FilledButton(
                          onPressed: () =>
                              setState(() => index = (index + 1) % deck.length),
                          child: Text(words[4]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
