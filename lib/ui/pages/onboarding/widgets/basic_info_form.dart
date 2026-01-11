import 'dart:io';

import 'package:app/core/utils/validation_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../data/models/requests/submit_basic_info_request.dart';
import '../onboarding_page_controller.dart';

class BasicInfoForm extends HookConsumerWidget {
  const BasicInfoForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final displayNameController = useTextEditingController();
    final ageController = useTextEditingController();
    final bioController = useTextEditingController();
    final selectedGender = useState<Gender>(Gender.male);
    final selectedImage = useState<File?>(null);
    final isUploading = useState<bool>(false);

    final formKey = useMemoized(() => GlobalKey<FormState>(), []);

    Future<void> pickImage() async {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        selectedImage.value = File(pickedFile.path);
      }
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '基本情報を入力してください',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Center(
                child: GestureDetector(
                  onTap: pickImage,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      shape: BoxShape.circle,
                      image: selectedImage.value != null
                          ? DecorationImage(
                              image: FileImage(selectedImage.value!),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: selectedImage.value == null
                        ? const Icon(
                            Icons.add_a_photo,
                            size: 40,
                            color: Colors.grey,
                          )
                        : null,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Center(
                child: Text(
                  'プロフィール画像を選択',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: displayNameController,
                validator: ValidationUtil()
                    .notEmpty()
                    .notNull()
                    .minLength(1)
                    .validate,
                decoration: const InputDecoration(
                  labelText: 'ニックネーム',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<Gender>(
                initialValue: selectedGender.value,
                decoration: const InputDecoration(
                  labelText: '性別',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: Gender.male, child: Text('男性')),
                  DropdownMenuItem(value: Gender.female, child: Text('女性')),
                  DropdownMenuItem(value: Gender.other, child: Text('その他')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    selectedGender.value = value;
                  }
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: ageController,
                validator: ValidationUtil().min(18).validate,
                decoration: const InputDecoration(
                  labelText: '年齢',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: bioController,
                validator: ValidationUtil().notEmpty().notNull().validate,
                decoration: const InputDecoration(
                  labelText: '自己紹介',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isUploading.value
                      ? null
                      : () async {
                          try {
                            isUploading.value = true;
                            if (!formKey.currentState!.validate()) {
                              return;
                            }

                            if (selectedImage.value == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('プロフィール画像を選択してください'),
                                ),
                              );
                              return;
                            }

                            final age = int.tryParse(ageController.text);
                            if (age == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('年齢は数字で入力してください')),
                              );
                              return;
                            }

                            await ref
                                .read(onboardingPageControllerProvider.notifier)
                                .submitBasicInfo(
                                  displayName: displayNameController.text,
                                  gender: selectedGender.value,
                                  age: age,
                                  bio: bioController.text,
                                  profileImage: selectedImage.value!,
                                );
                          } finally {
                            isUploading.value = false;
                          }
                        },
                  child: isUploading.value
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('次へ'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
