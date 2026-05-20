import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../controllers/home_controller.dart';
import '../widgets/featured_article_card.dart';
import '../widgets/article_card.dart';
import '../../../core/widgets/user_avatar.dart';
import '../../auth/controllers/auth_controller.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final articlesAsync = ref.watch(homeArticlesProvider);
    final selectedCategory = ref.watch(homeCategoryProvider);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: theme.scaffoldBackgroundColor,
        title: const Text(
          'THE JOURNAL',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () => context.push('/settings'),
              child: UserAvatar(
                radius: 16,
                avatarPath: ref.watch(authControllerProvider).user?.avatar,
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: theme.colorScheme.surfaceContainerHighest,
                ),
              ),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _buildTab(
                    context,
                    ref,
                    'Dành cho bạn',
                    category: 'top',
                    isActive: selectedCategory == 'top',
                  ),
                  _buildTab(
                    context,
                    ref,
                    'Xu hướng',
                    category: 'technology',
                    isActive: selectedCategory == 'technology',
                  ),
                  _buildTab(
                    context,
                    ref,
                    'Mới nhất',
                    category: 'science',
                    isActive: selectedCategory == 'science',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: articlesAsync.when(
        data: (articles) {
          if (articles.isEmpty) {
            return const Center(child: Text('Không tìm thấy bài viết nào.'));
          }

          final featuredArticle = articles.first;
          final listArticles = articles.skip(1).toList();

          return RefreshIndicator(
            onRefresh: () => ref.read(homeArticlesProvider.notifier).refresh(),
            child: NotificationListener<ScrollNotification>(
              onNotification: (ScrollNotification scrollInfo) {
                if (scrollInfo.metrics.pixels ==
                    scrollInfo.metrics.maxScrollExtent) {
                  ref.read(homeArticlesProvider.notifier).loadMore();
                }
                return false;
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                // Tổng số lượng item = 1 (Featured) + danh sách thường + 1 (Loading Indicator ở cuối)
                itemCount: listArticles.length + 2,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: FeaturedArticleCard(article: featuredArticle),
                    );
                  }

                  if (index == listArticles.length + 1) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.0),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  final articleIndex = index - 1;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: ArticleCard(article: listArticles[articleIndex]),
                  );
                },
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Lỗi: $error')),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: theme.colorScheme.surfaceContainerHighest),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: 0,
          elevation: 0,
          backgroundColor: theme.scaffoldBackgroundColor,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: theme.colorScheme.primary,
          unselectedItemColor: theme.colorScheme.onSurfaceVariant,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 10,
            letterSpacing: 1,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 10,
            letterSpacing: 1,
          ),
          onTap: (index) {
            if (index == 1) {
              context.go('/explore');
            } else if (index == 2) {
              context.go('/saved');
            } else if (index == 3) {
              context.go('/settings');
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: 'TRANG CHỦ',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'KHÁM PHÁ',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark_border),
              label: 'ĐÃ LƯU',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              label: 'CÀI ĐẶT',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(
    BuildContext context,
    WidgetRef ref,
    String text, {
    required String category,
    bool isActive = false,
  }) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: InkWell(
        onTap: () {
          ref.read(homeCategoryProvider.notifier).setCategory(category);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isActive
                    ? theme.colorScheme.primary
                    : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            text,
            style: theme.textTheme.labelSmall?.copyWith(
              color: isActive
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurfaceVariant,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
