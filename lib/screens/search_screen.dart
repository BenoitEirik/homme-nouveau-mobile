import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:homme_nouveau/core/data.dart';
import 'package:homme_nouveau/core/theme.dart';
import 'package:homme_nouveau/screens/article_detail_screen.dart';
import 'package:homme_nouveau/widgets/article_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  List<String> _suggestions = [];
  final List<String> _history = ['pape Léon XIV', 'pape', 'papa'];
  bool _hasSearched = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    setState(() {
      _hasSearched = false;
      if (value.isEmpty) {
        _suggestions = [];
      } else {
        _suggestions = _history
            .where((item) => item.toLowerCase().contains(value.toLowerCase()))
            .toList();
      }
    });
  }

  void _onSubmitted(String value) {
    setState(() {
      _hasSearched = true;
      _suggestions = [];
    });
  }

  void _clear() {
    _controller.clear();
    setState(() {
      _hasSearched = false;
      _suggestions = [];
    });
  }

  List<dynamic> get _results {
    final query = _controller.text.toLowerCase();
    return articles
        .where((a) =>
            a.title.toLowerCase().contains(query) ||
            a.tags.any((t) => t.toLowerCase().contains(query)))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.text,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: ShadInput(
          controller: _controller,
          placeholder: const Text('Recherche'),
          onChanged: _onChanged,
          onSubmitted: _onSubmitted,
          autofocus: true,
          textInputAction: TextInputAction.search,
          trailing: _controller.text.isNotEmpty
              ? ShadButton.ghost(
                  onPressed: _clear,
                  child: const Icon(Icons.close, size: 20),
                )
              : null,
        ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_controller.text.isEmpty) {
      return _buildHistory();
    }

    if (_suggestions.isNotEmpty) {
      return _buildSuggestions();
    }

    if (_hasSearched) {
      final results = _results;
      if (results.isEmpty) {
        return const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Aucun résultat',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
              fontStyle: FontStyle.italic,
            ),
          ),
        );
      }

      return ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: results.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: 28),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Text(
              '${results.length} résultats',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
                fontStyle: FontStyle.italic,
              ),
            );
          }
          final article = results[index - 1];
          return ArticleCard(
            article: article,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ArticleDetailScreen(article: article),
                ),
              );
            },
          );
        },
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildSuggestions() {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _suggestions.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final suggestion = _suggestions[index];
        return ListTile(
          leading: const Icon(Icons.history, color: AppColors.textMuted),
          title: Text(suggestion),
          onTap: () {
            _controller.text = suggestion;
            _onSubmitted(suggestion);
          },
        );
      },
    );
  }

  Widget _buildHistory() {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _history.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = _history[index];
        return ListTile(
          leading: const Icon(Icons.history, color: AppColors.textMuted),
          title: Text(item),
          onTap: () {
            _controller.text = item;
            _onSubmitted(item);
          },
        );
      },
    );
  }
}
