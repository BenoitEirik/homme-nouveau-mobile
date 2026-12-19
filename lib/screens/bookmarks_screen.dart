import 'package:flutter/material.dart';
import 'package:homme_nouveau/core/data.dart';
import 'package:homme_nouveau/core/theme.dart';
import 'package:homme_nouveau/models/bookmark_list.dart';
import 'package:homme_nouveau/screens/bookmark_list_screen.dart';
import 'package:homme_nouveau/widgets/app_header.dart';
import 'package:homme_nouveau/widgets/article_card.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  void _openList(BuildContext context, BookmarkList list) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BookmarkListScreen(bookmarkList: list),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: AppHeader(),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 12),
              child: Text(
                'Listes',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList.separated(
              itemCount: bookmarkLists.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final list = bookmarkLists[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    list.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text,
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${list.articleCount} articles',
                        style: const TextStyle(color: AppColors.textMuted),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.chevron_right, color: AppColors.textMuted),
                    ],
                  ),
                  onTap: () => _openList(context, list),
                );
              },
            ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(left: 16, right: 16, top: 32, bottom: 12),
              child: Text(
                'Tous les articles sauvegardés',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList.separated(
              itemCount: articles.length,
              separatorBuilder: (_, _) => const SizedBox(height: 28),
              itemBuilder: (context, index) {
                return ArticleCard(article: articles[index]);
              },
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}
