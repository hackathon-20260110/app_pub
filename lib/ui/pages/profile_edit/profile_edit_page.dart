import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:app/ui/pages/profile_edit/profile_edit_page_controller.dart';
import 'package:app/ui/pages/profile/profile_page_controller.dart';
import 'package:app/providers/current_user.dart';
import 'package:app/ui/components/loading_screen.dart';
import 'package:app/ui/components/error_screen.dart';
import 'package:app/core/theme.dart';
import 'package:app/core/utils/image_utils.dart';

class ProfileEditPage extends HookConsumerWidget {
  const ProfileEditPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserProvider);
    final userId = currentUser.value?.uid ?? '';

    if (userId.isEmpty) {
      return const ErrorScreen(error: 'ユーザー情報を取得できません');
    }

    final profileAsync = ref.watch(profilePageControllerProvider(userId));

    return profileAsync.when(
      loading: () => const LoadingScreen(),
      error: (error, stack) => ErrorScreen(error: error.toString()),
      data: (profileData) =>
          _ProfileEditForm(profileData: profileData, userId: userId),
    );
  }
}

class _ProfileEditForm extends HookConsumerWidget {
  const _ProfileEditForm({required this.profileData, required this.userId});

  final dynamic profileData;
  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final displayNameController = useTextEditingController(
      text: profileData.basicInfo.displayName,
    );
    final ageController = useTextEditingController(
      text: profileData.basicInfo.age.toString(),
    );
    final bioController = useTextEditingController(
      text: profileData.basicInfo.bio,
    );
    final selectedGender = useState<String>(profileData.basicInfo.gender);
    final profileImageBase64 = useState<String?>(null);
    final isSaving = useState(false);

    // 画像選択ダイアログ
    Future<void> showImagePickerDialog() async {
      final result = await showDialog<String>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('画像を選択'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('ギャラリーから選択'),
                onTap: () async {
                  final image = await ImageUtils.pickImageFromGallery();
                  if (context.mounted) {
                    Navigator.pop(context, image);
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('カメラで撮影'),
                onTap: () async {
                  final image = await ImageUtils.pickImageFromCamera();
                  if (context.mounted) {
                    Navigator.pop(context, image);
                  }
                },
              ),
            ],
          ),
        ),
      );

      if (result != null) {
        profileImageBase64.value = result;
      }
    }

    // 保存処理
    Future<void> handleSave() async {
      if (isSaving.value) return;

      isSaving.value = true;

      try {
        final controller = ref.read(profileEditPageControllerProvider.notifier);
        await controller.updateBasicProfile(
          displayName: displayNameController.text,
          age: int.tryParse(ageController.text),
          bio: bioController.text,
          gender: selectedGender.value,
          profileImageBase64: profileImageBase64.value,
        );

        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('プロフィールを更新しました')));
          context.pop();
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('更新に失敗しました: $e')));
        }
      } finally {
        isSaving.value = false;
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('プロフィール編集'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.coralRed,
        elevation: 0,
        actions: [
          if (isSaving.value)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            )
          else
            TextButton(
              onPressed: handleSave,
              child: const Text(
                '保存',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // プロフィール画像
            Center(
              child: GestureDetector(
                onTap: showImagePickerDialog,
                child: Stack(
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey[200],
                        image: profileImageBase64.value != null
                            ? null
                            : (profileData.basicInfo.profileImageUrl != null
                                  ? DecorationImage(
                                      image: NetworkImage(
                                        profileData.basicInfo.profileImageUrl,
                                      ),
                                      fit: BoxFit.cover,
                                    )
                                  : null),
                      ),
                      child: profileImageBase64.value != null
                          ? ClipOval(
                              child: Image.memory(
                                Uri.parse(
                                  profileImageBase64.value!,
                                ).data!.contentAsBytes(),
                                fit: BoxFit.cover,
                              ),
                            )
                          : (profileData.basicInfo.profileImageUrl == null
                                ? const Icon(
                                    Icons.person,
                                    size: 60,
                                    color: Colors.grey,
                                  )
                                : null),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          size: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // 表示名
            _buildTextField(
              controller: displayNameController,
              label: '表示名',
              icon: Icons.person,
            ),
            const SizedBox(height: 16),

            // 年齢
            _buildTextField(
              controller: ageController,
              label: '年齢',
              icon: Icons.cake,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),

            // 性別
            _buildGenderSelector(
              selectedGender: selectedGender.value,
              onChanged: (value) => selectedGender.value = value ?? 'other',
            ),
            const SizedBox(height: 16),

            // 自己紹介
            _buildTextField(
              controller: bioController,
              label: '自己紹介',
              icon: Icons.description,
              maxLines: 5,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppColors.coralRed),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  Widget _buildGenderSelector({
    required String selectedGender,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.wc, color: AppColors.coralRed, size: 20),
              const SizedBox(width: 8),
              const Text(
                '性別',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          RadioGroup<String>(
            onChanged: onChanged,
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => onChanged('male'),
                    child: Row(
                      children: [
                        Radio<String>(
                          value: 'male',
                          activeColor: AppColors.coralRed,
                        ),
                        const Text('男性'),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () => onChanged('female'),
                    child: Row(
                      children: [
                        Radio<String>(
                          value: 'female',
                          activeColor: AppColors.coralRed,
                        ),
                        const Text('女性'),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () => onChanged('other'),
                    child: Row(
                      children: [
                        Radio<String>(
                          value: 'other',
                          activeColor: AppColors.coralRed,
                        ),
                        const Text('その他'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
