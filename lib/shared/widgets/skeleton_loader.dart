import 'package:flutter/material.dart';

/// Skeleton para la card de Pokémon durante la carga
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
                _buildSkeleton(40, 12),
                const SizedBox(height: 8),
                _buildSkeleton(120, 18),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildSkeleton(60, 20),
                    const SizedBox(width: 6),
                    _buildSkeleton(60, 20),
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

  Widget _buildSkeleton(double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class PokemonDetailSkeleton extends StatelessWidget {
  const PokemonDetailSkeleton({super.key});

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
                _buildSkeleton(150, 28),
                const SizedBox(height: 16),
                const Row(
                  children: [
                    _SkeletonItem(width: 80, height: 28),
                    SizedBox(width: 8),
                    _SkeletonItem(width: 80, height: 28),
                  ],
                ),
                const SizedBox(height: 24),
                _buildSkeleton(double.infinity, 16),
                const SizedBox(height: 8),
                _buildSkeleton(double.infinity, 16),
                const SizedBox(height: 8),
                _buildSkeleton(200, 16),
                const SizedBox(height: 24),
                _buildSkeleton(100, 14),
                const SizedBox(height: 8),
                _buildSkeleton(double.infinity, 56),
                const SizedBox(height: 24),
                _buildSkeleton(100, 14),
                const SizedBox(height: 8),
                _buildSkeleton(double.infinity, 56),
                const SizedBox(height: 8),
                _buildSkeleton(double.infinity, 56),
                const SizedBox(height: 24),
                Row(
                  children: [
                    const Expanded(child: _SkeletonItem(width: double.infinity, height: 80)),
                    const SizedBox(width: 16),
                    const Expanded(child: _SkeletonItem(width: double.infinity, height: 80)),
                  ],
                ),
                const SizedBox(height: 24),
                _buildSkeleton(120, 18),
                const SizedBox(height: 12),
                const Row(
                  children: [
                    _SkeletonItem(width: 80, height: 36),
                    SizedBox(width: 8),
                    _SkeletonItem(width: 80, height: 36),
                  ],
                ),
                const SizedBox(height: 24),
                _buildSkeleton(100, 18),
                const SizedBox(height: 12),
                _buildSkeleton(double.infinity, 40),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSkeleton(double width, double height) {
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

class _SkeletonItem extends StatelessWidget {
  final double width;
  final double height;

  const _SkeletonItem({
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
