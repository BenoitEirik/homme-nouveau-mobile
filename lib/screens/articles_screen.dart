import 'package:flutter/material.dart';
import 'package:homme_nouveau/core/data.dart';
import 'package:homme_nouveau/core/theme.dart';
import 'package:homme_nouveau/models/article.dart';
import 'package:homme_nouveau/screens/article_detail_screen.dart';
import 'package:homme_nouveau/screens/search_screen.dart';
import 'package:homme_nouveau/widgets/app_header.dart';
import 'package:homme_nouveau/widgets/article_card.dart';
import 'package:homme_nouveau/widgets/article_tags_filter.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ArticlesScreen extends StatefulWidget {
  const ArticlesScreen({super.key});

  @override
  State<ArticlesScreen> createState() => _ArticlesScreenState();
}

class _ArticlesScreenState extends State<ArticlesScreen> {
  void _openArticle(Article article) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ArticleDetailScreen(article: article)),
    );
  }

  void _openSearch() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const SearchScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: false,
            snap: false,
            backgroundColor: Colors.white,
            foregroundColor: AppColors.text,
            elevation: 0,
            automaticallyImplyLeading: false,
            toolbarHeight: 56,
            title: AppHeader(onSearchTap: _openSearch, applySafeArea: false),
          ),
          SliverToBoxAdapter(
            child: _FeaturedCarousel(
              articles: articles,
              onArticleTap: _openArticle,
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 32, 0, 16),
              child: _IssueBanner(onRead: () {}),
            ),
          ),
          SliverPersistentHeader(pinned: true, delegate: _StickyTagsDelegate()),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList.separated(
              itemCount: articles.length,
              separatorBuilder: (_, _) => const SizedBox(height: 28),
              itemBuilder: (context, index) {
                return ArticleCard(
                  article: articles[index],
                  onTap: () => _openArticle(articles[index]),
                );
              },
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

class _StickyTagsDelegate extends SliverPersistentHeaderDelegate {
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return const ArticleTagsFilter(
      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 16),
    );
  }

  @override
  double get maxExtent => 40;

  @override
  double get minExtent => 40;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}

class _FeaturedCarousel extends StatelessWidget {
  final List<Article> articles;
  final ValueChanged<Article> onArticleTap;

  const _FeaturedCarousel({required this.articles, required this.onArticleTap});

  @override
  Widget build(BuildContext context) {
    const loopCount = 1000;
    final initialPage = (articles.length * loopCount) ~/ 2;

    return SizedBox(
      height: 200,
      child: PageView.builder(
        controller: PageController(
          viewportFraction: 0.88,
          initialPage: initialPage,
        ),
        itemCount: articles.length * loopCount,
        itemBuilder: (context, index) {
          final article = articles[index % articles.length];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: GestureDetector(
              onTap: () => onArticleTap(article),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    article.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        Container(color: AppColors.surface),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.1),
                          Colors.black.withValues(alpha: 0.6),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 24,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          article.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            shadows: [
                              Shadow(color: Colors.black54, blurRadius: 6),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        ShadButton(
                          onPressed: () => onArticleTap(article),
                          child: const Text('Lire l\'article'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _IssueBanner extends StatelessWidget {
  final VoidCallback onRead;

  const _IssueBanner({required this.onRead});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Transform.translate(
            offset: const Offset(0, -16),
            child: Container(
              margin: const EdgeInsets.only(left: 16),
              decoration: const BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Image.network(
                bimensuelCoverUrl,
                width: 110,
                height: 150,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  width: 110,
                  height: 150,
                  color: AppColors.primaryDark,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 20, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Le numéro de la quinzaine',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ShadButton(
                      onPressed: onRead,
                      backgroundColor: AppColors.text,
                      child: const Text('Lire ce numéro'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
