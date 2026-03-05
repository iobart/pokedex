import 'package:flutter/material.dart';

class PokemonCardSkeleton extends StatelessWidget {
  const PokemonCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: 120,
                  height: 18,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 60,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 85,
            height: 85,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailSkeleton extends StatelessWidget {
  const DetailSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 300,
          floating: false,
          pinned: true,
          backgroundColor: Colors.grey[200],
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              color: Colors.grey[200],
              child: Center(
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 150,
                  height: 28,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 16),
                const Row(
                  children: [
                    SkeletonItem(width: 80, height: 28),
                    SizedBox(width: 8),
                    SkeletonItem(width: 80, height: 28),
                  ],
                ),
                const SizedBox(height: 24),
                const SkeletonItem(width: double.infinity, height: 16),
                const SizedBox(height: 8),
                const SkeletonItem(width: double.infinity, height: 16),
                const SizedBox(height: 8),
                const SkeletonItem(width: 200, height: 16),
                const SizedBox(height: 24),
                Row(
                  children: [
                    const Expanded(
                      child: SkeletonItem(width: double.infinity, height: 56),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: SkeletonItem(width: double.infinity, height: 56),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    const Expanded(
                      child: SkeletonItem(width: double.infinity, height: 80),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: SkeletonItem(width: double.infinity, height: 80),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const SkeletonItem(width: 120, height: 18),
                const SizedBox(height: 12),
                const Row(
                  children: [
                    SkeletonItem(width: 80, height: 36),
                    SizedBox(width: 8),
                    SkeletonItem(width: 80, height: 36),
                  ],
                ),
                const SizedBox(height: 24),
                const SkeletonItem(width: 100, height: 18),
                const SizedBox(height: 12),
                const SkeletonItem(width: double.infinity, height: 40),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class SkeletonItem extends StatelessWidget {
  final double width;
  final double height;

  const SkeletonItem({
    super.key,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width == double.infinity ? double.infinity : width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
