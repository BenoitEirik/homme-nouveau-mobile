import 'package:flutter/material.dart';
import 'package:homme_nouveau/core/data.dart';
import 'package:homme_nouveau/widgets/tag_chip.dart';

class ArticleTagsFilter extends StatefulWidget {
  final EdgeInsetsGeometry padding;
  final ValueChanged<String>? onFilterChanged;

  const ArticleTagsFilter({
    super.key,
    this.padding = const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
    this.onFilterChanged,
  });

  @override
  State<ArticleTagsFilter> createState() => _ArticleTagsFilterState();
}

class _ArticleTagsFilterState extends State<ArticleTagsFilter> {
  String _selectedFilter = articleFilters.first;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: widget.padding,
      child: SizedBox(
        height: 28,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: articleFilters.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final filter = articleFilters[index];
            final isSelected = filter == _selectedFilter;
            return TagChip(
              label: filter,
              isSelected: isSelected,
              onTap: () {
                setState(() => _selectedFilter = filter);
                widget.onFilterChanged?.call(filter);
              },
            );
          },
        ),
      ),
    );
  }
}
