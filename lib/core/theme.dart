import 'package:flutter/material.dart';

/// アプリアイコンから抽出したカスタムカラー定義
class AppColors {
  // アイコン左側の吹き出し（グラデーションの始点）
  static const Color coralRed = Color(0xFFFF5E62);

  // アイコン左側の吹き出し（グラデーションの終点）
  static const Color sunOrange = Color(0xFFFF9966);

  // 手前の吹き出しの縁取りに使われている淡いピンク
  static const Color peachOutline = Color(0xFFFFC3A0);

  // テキストなどの基本色
  static const Color white = Colors.white;
  static const Color black = Color(0xFF333333);

  // アイコンの特徴であるグラデーション
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [coralRed, sunOrange],
  );
}

/// テーマ定義
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,

      // 基本のカラースキーム
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.coralRed, // ベースカラー
        primary: AppColors.coralRed,
        secondary: AppColors.sunOrange,
        tertiary: AppColors.peachOutline,
        surface: Colors.white,
        surfaceBright: Colors.white,
        brightness: Brightness.light,
      ),

      // AppBarのテーマ
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.coralRed, // タイトル色
        elevation: 0,
        centerTitle: true,
      ),

      // フローティングアクションボタン（グラデーションはContainerでやる必要があるため、ここでは単色設定）
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.coralRed,
        foregroundColor: Colors.white,
      ),

      // ボタンのテーマ
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.coralRed,
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),

      // テキストフィールドのフォーカス色などを調整
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFF5F5F5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.peachOutline, width: 2),
        ),
      ),

      // ボトムナビゲーションバーのテーマ
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: AppColors.peachOutline.withValues(alpha: 0.3),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: AppColors.coralRed,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            );
          }
          return TextStyle(
            color: AppColors.black.withValues(alpha: 0.6),
            fontSize: 12,
          );
        }),
      ),
    );
  }
}
