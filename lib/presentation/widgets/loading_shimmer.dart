// Skeleton loading placeholders for the country list and detail page.
//
// Colors are derived from the theme brightness so the shimmer looks correct in
// both light and dark mode. CountryDetailShimmer mirrors the real page's
// CustomScrollView structure (SliverAppBar + SliverList) so there is no layout
// jump when the loaded content replaces the skeleton.

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CountryListShimmer extends StatelessWidget {
  final int itemCount;
  const CountryListShimmer({super.key, this.itemCount = 8});

  /// Renders [itemCount] shimmering card skeletons in a non-scrollable list.
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: itemCount,
      itemBuilder: (_, __) => _CountryCardSkeleton(
        baseColor: _baseColor(context),
        highlightColor: _highlightColor(context),
      ),
    );
  }
}

class CountryDetailShimmer extends StatelessWidget {
  const CountryDetailShimmer({super.key});

  /// Renders a shimmering CustomScrollView that mirrors the real detail page layout.
  @override
  Widget build(BuildContext context) {
    final base = _baseColor(context);
    final highlight = _highlightColor(context);

    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: highlight,
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 240,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(color: Colors.grey),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const _SkeletonBox(width: 120, height: 20),
                const SizedBox(height: 16),
                ...List.generate(
                  6,
                  (_) => const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        _SkeletonBox(width: 100, height: 14),
                        SizedBox(width: 16),
                        _SkeletonBox(width: 160, height: 14),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const _SkeletonBox(width: 120, height: 20),
                const SizedBox(height: 12),
                ...List.generate(
                  3,
                  (_) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _SkeletonRounded(
                      height: 72,
                      radius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _CountryCardSkeleton extends StatelessWidget {
  final Color baseColor;
  final Color highlightColor;
  const _CountryCardSkeleton({
    required this.baseColor,
    required this.highlightColor,
  });

  /// Renders a shimmer-animated skeleton matching the CountryCard layout.
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: const Card(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              _SkeletonCircle(size: 52),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SkeletonBox(width: 140, height: 16),
                    SizedBox(height: 6),
                    _SkeletonBox(width: 100, height: 12),
                    SizedBox(height: 8),
                    _SkeletonBox(width: 160, height: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Returns the shimmer base color appropriate for the current theme brightness.
Color _baseColor(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
        ? Colors.grey[700]!
        : Colors.grey[300]!;

/// Returns the shimmer highlight color appropriate for the current theme brightness.
Color _highlightColor(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
        ? Colors.grey[600]!
        : Colors.grey[100]!;

class _SkeletonCircle extends StatelessWidget {
  final double size;
  const _SkeletonCircle({required this.size});

  /// Renders a grey circle placeholder (used for the flag position in card skeletons).
  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Colors.grey,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _SkeletonBox extends StatelessWidget {
  final double width;
  final double height;
  const _SkeletonBox({required this.width, required this.height});

  /// Renders a rounded grey rectangle placeholder for text lines.
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class _SkeletonRounded extends StatelessWidget {
  final double height;
  final BorderRadius radius;
  const _SkeletonRounded({required this.height, required this.radius});

  /// Renders a full-width grey block with a custom border radius (used for card-shaped skeletons).
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(color: Colors.grey, borderRadius: radius),
    );
  }
}
