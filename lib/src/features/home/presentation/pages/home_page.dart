import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/home_cubit.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const _logoUrl =
      'assets/logo.png';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _SearchBar(theme: theme)),
                SliverToBoxAdapter(child: _BannerCarousel(urls: state.banners)),
                SliverToBoxAdapter(
                  child: _CategoryRow(title: '', urls: const []),
                ),
                SliverToBoxAdapter(
                  child: _HorizontalLogos(title: ''),
                ), // spacing handled
                SliverToBoxAdapter(child: _HorizontalLogos(title: '')),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      'New Season',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SliverList.separated(
                  itemBuilder: (context, index) {
                    final imageUrl =
                        state.verticalCategoryUrls[index %
                            state.verticalCategoryUrls.length];
                    return _VerticalCategoryCard(imageUrl: imageUrl);
                  },
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemCount: state.verticalCategoryUrls.length,
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final ThemeData theme;
  const _SearchBar({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search),
          hintText: 'Search Product',
          filled: true,
          fillColor: theme.colorScheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28),
            borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28),
            borderSide: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}

class _BannerCarousel extends StatelessWidget {
  final List<String> urls;
  const _BannerCarousel({required this.urls});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: CarouselSlider(
          options: CarouselOptions(
            height: 220,
            viewportFraction: 1.0,
            autoPlay: true,
          ),
          items:
              urls
                  .map(
                    (u) => CachedNetworkImage(
                      imageUrl: u,
                      fit: BoxFit.cover,
                      placeholder:
                          (c, _) => Container(
                            color: Colors.grey.shade200,
                            height: 220,
                          ),
                      errorWidget: (c, _, __) => const Icon(Icons.broken_image),
                    ),
                  )
                  .toList(),
        ),
      ),
    );
  }
}

class _HorizontalLogos extends StatelessWidget {
  final String title;
  const _HorizontalLogos({required this.title});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(HomePage._logoUrl, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 8),
              const Text('Accessories'),
            ],
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemCount: 8,
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  final String title;
  final List<String> urls;
  const _CategoryRow({required this.title, required this.urls});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}

class _VerticalCategoryCard extends StatelessWidget {
  final String imageUrl;
  const _VerticalCategoryCard({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              left: 16,
              bottom: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface.withOpacity(0.85),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Text(
                      'نساء',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(width: 1, height: 18, color: Colors.black12),
                    const SizedBox(width: 12),
                    Text(
                      'رجال',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
