import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class VocabularyCollectionScreen extends StatefulWidget {
  const VocabularyCollectionScreen({super.key});

  @override
  State<VocabularyCollectionScreen> createState() => _VocabularyCollectionScreenState();
}

class _VocabularyCollectionScreenState extends State<VocabularyCollectionScreen> {
  int _selectedTab = 0;
  final _tabs = ['All', 'Saved', 'Mastered', 'Practice'];

  final _words = [
    _Word('Ephemeral', 'adj', 'Lasting for a very short time', 'The ephemeral beauty of cherry blossoms.', false),
    _Word('Eloquent', 'adj', 'Fluent or persuasive in speaking or writing', 'She gave an eloquent speech.', true),
    _Word('Resilient', 'adj', 'Able to recover quickly from difficulties', 'Children are often resilient.', false),
    _Word('Ambiguous', 'adj', 'Having more than one possible meaning', 'The instructions were ambiguous.', true),
    _Word('Meticulous', 'adj', 'Showing great attention to detail', 'He was meticulous in his work.', false),
    _Word('Candid', 'adj', 'Truthful and straightforward', 'She was candid about her feelings.', false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18),
          onPressed: () => context.go('/home'),
        ),
        title: const Text('Vocabulary', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _tabs.asMap().entries.map((e) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _TabChip(
                    label: e.value,
                    isSelected: _selectedTab == e.key,
                    onTap: () => setState(() => _selectedTab = e.key),
                  ),
                )).toList(),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              itemCount: _words.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) => _WordCard(word: _words[i]),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _TabChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const _TabChip({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.cardBg,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : AppColors.textGrey,
          ),
        ),
      ),
    );
  }
}

class _Word {
  final String word;
  final String partOfSpeech;
  final String definition;
  final String example;
  final bool isSaved;
  _Word(this.word, this.partOfSpeech, this.definition, this.example, this.isSaved);
}

class _WordCard extends StatefulWidget {
  final _Word word;
  const _WordCard({required this.word});

  @override
  State<_WordCard> createState() => _WordCardState();
}

class _WordCardState extends State<_WordCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _isExpanded = !_isExpanded),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        widget.word.word,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textDark),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          widget.word.partOfSpeech,
                          style: const TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  widget.word.isSaved ? Icons.bookmark : Icons.bookmark_border,
                  color: widget.word.isSaved ? AppColors.primary : AppColors.textLight,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(widget.word.definition, style: const TextStyle(fontSize: 13, color: AppColors.textGrey, height: 1.4)),
            if (_isExpanded) ...[
              const SizedBox(height: 10),
              const Divider(color: AppColors.border),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.format_quote, size: 16, color: AppColors.primary),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      widget.word.example,
                      style: const TextStyle(fontSize: 13, color: AppColors.textDark, fontStyle: FontStyle.italic, height: 1.4),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
