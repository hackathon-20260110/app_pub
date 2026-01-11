import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:app/core/theme.dart';

/// 写真アイテム（ロック状態を含む）
class PhotoItem {
  final String url;
  final bool isLocked;

  const PhotoItem({required this.url, required this.isLocked});
}

/// プロフィール写真ギャラリーコンポーネント
/// メイン写真とサブ写真を表示し、スワイプで切り替え可能
/// ロックされた写真はぼかして表示される
class ProfilePhotoGallery extends HookWidget {
  const ProfilePhotoGallery({
    super.key,
    required this.photoItems,
    this.height = 400,
  });

  final List<PhotoItem> photoItems;
  final double height;

  @override
  Widget build(BuildContext context) {
    final currentIndex = useState(0);
    final pageController = usePageController();

    useEffect(() {
      pageController.addListener(() {
        final newIndex = pageController.page?.round() ?? 0;
        if (newIndex != currentIndex.value) {
          currentIndex.value = newIndex;
        }
      });
      return null;
    }, [pageController]);

    if (photoItems.isEmpty) {
      return Container(
        height: height,
        color: Colors.grey[200],
        child: const Center(
          child: Icon(Icons.person, size: 80, color: Colors.grey),
        ),
      );
    }

    return Stack(
      children: [
        // 写真スライダー
        SizedBox(
          height: height,
          child: PageView.builder(
            controller: pageController,
            itemCount: photoItems.length,
            itemBuilder: (context, index) {
              final photoItem = photoItems[index];
              return _buildPhotoItem(photoItem);
            },
          ),
        ),

        // インジケーター
        if (photoItems.length > 1)
          Positioned(
            top: 16,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                photoItems.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: 32,
                  height: 4,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    color: currentIndex.value == index
                        ? Colors.white
                        : Colors.white.withValues(alpha: 0.4),
                  ),
                ),
              ),
            ),
          ),

        // 左右の透明タップエリア（ユーザビリティ向上）
        if (photoItems.length > 1)
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (currentIndex.value > 0) {
                      pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  behavior: HitTestBehavior.translucent,
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (currentIndex.value < photoItems.length - 1) {
                      pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  behavior: HitTestBehavior.translucent,
                ),
              ),
            ],
          ),
      ],
    );
  }

  /// 写真アイテムを構築（ロック状態に応じてぼかしを適用）
  Widget _buildPhotoItem(PhotoItem photoItem) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // 写真本体
        Image.network(
          photoItem.url,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[200],
              child: const Center(
                child: Icon(Icons.broken_image, size: 80, color: Colors.grey),
              ),
            );
          },
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              color: Colors.grey[100],
              child: Center(
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                      : null,
                  color: AppColors.coralRed,
                ),
              ),
            );
          },
        ),

        // ロックされている場合、ぼかし効果とロック表示を追加
        if (photoItem.isLocked)
          ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
              child: Container(
                color: Colors.black.withValues(alpha: 0.3),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.lock,
                          size: 48,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'ミッションをクリアすると\n見れるようになります',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
