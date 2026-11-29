import 'package:flutter/material.dart';

import '../../../core/localization/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_layout.dart';

/// Form edit profil.
///
/// Controller dimiliki oleh [ProfileScreen] agar nilai awal, pembatalan, dan
/// penyimpanan tetap berada di satu tempat. Widget ini hanya mengatur
/// tampilan serta validasi input.
class ProfileEditForm extends StatelessWidget {
  const ProfileEditForm({
    super.key,
    required this.formKey,
    required this.namaController,
    required this.emailController,
    required this.noHpController,
    required this.isSaving,
    required this.onSave,
    required this.onCancel,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController namaController;
  final TextEditingController emailController;
  final TextEditingController noHpController;
  final bool isSaving;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.softBorder),
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              t.profileEditTitle,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.2,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              t.profileEditSubtitle,
              style: const TextStyle(
                fontSize: 12,
                height: 1.4,
                color: AppColors.secondaryText,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            TextFormField(
              controller: namaController,
              textCapitalization: TextCapitalization.words,
              enabled: !isSaving,
              decoration: InputDecoration(
                labelText: t.profileFullName,
                prefixIcon: const Icon(Icons.person_outline),
              ),
              validator: (value) {
                final text = value?.trim() ?? '';
                if (text.isEmpty) return t.profileNameRequired;
                if (text.length < 5) return t.profileNameMin;
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: emailController,
              enabled: false,
              decoration: InputDecoration(
                labelText: t.profileEmail,
                prefixIcon: const Icon(Icons.mail_outline),
                helperText: t.profileEmailLocked,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: noHpController,
              enabled: !isSaving,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: t.profilePhone,
                hintText: t.profilePhoneHint,
                prefixIcon: const Icon(Icons.phone_outlined),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            ElevatedButton(
              onPressed: isSaving ? null : onSave,
              child: isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.white,
                      ),
                    )
                  : Text(t.profileSaveChanges),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextButton(
              onPressed: isSaving ? null : onCancel,
              child: Text(t.commonCancel),
            ),
          ],
        ),
      ),
    );
  }
}
