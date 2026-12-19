import 'package:flutter/material.dart';
import 'package:homme_nouveau/core/theme.dart';
import 'package:homme_nouveau/models/article.dart';
import 'package:homme_nouveau/widgets/tag_chip.dart';

class ArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback? onTap;
  final double? height;

  const ArticleCard({
    super.key,
    required this.article,
    this.onTap,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            article.imageUrl,
            height: height ?? 200,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              height: height ?? 200,
              color: AppColors.surface,
              child: const Center(child: Icon(Icons.image)),
            ),
          ),
          const SizedBox(height: 10),
          if (article.tags.isNotEmpty)
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: article.tags
                  .map((tag) => TagChip(label: tag.toUpperCase(), isSelected: true))
                  .toList(),
            ),
          if (article.tags.isNotEmpty) const SizedBox(height: 10),
          Text(
            article.title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppColors.text,
              height: 1.25,
            ),
          ),
          if (article.subtitle != null) ...[
            const SizedBox(height: 6),
            Text(
              article.subtitle!,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textMuted,
                height: 1.35,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
