import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:app/core/theme.dart';

/// 基本情報表示コンポーネント
class ProfileBasicInfo extends HookWidget {
  const ProfileBasicInfo({
    super.key,
    required this.nickname,
    required this.age,
    this.location,
    this.occupation,
    this.height,
  });

  final String nickname;
  final int age;
  final String? location;
  final String? occupation;
  final int? height;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ニックネームと年齢（大きく表示）
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              nickname,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '$age歳',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: AppColors.black.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // その他の基本情報（アイコン付き）
        if (location != null)
          _buildInfoRow(icon: Icons.location_on, label: location!),
        if (occupation != null)
          _buildInfoRow(icon: Icons.work, label: occupation!),
        if (height != null)
          _buildInfoRow(icon: Icons.height, label: '${height}cm'),
      ],
    );
  }

  Widget _buildInfoRow({required IconData icon, required String label}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.coralRed),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 15, color: AppColors.black),
          ),
        ],
      ),
    );
  }
}
