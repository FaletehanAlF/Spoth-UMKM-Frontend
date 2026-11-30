import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/localization/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../models/user_model.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/app_button.dart';
import '../../widgets/auth_widgets.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  String? _role;
  String? _roleError;

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateNama(String? value) {
    final t = AppStrings.of(context);
    final text = value?.trim() ?? '';
    if (text.isEmpty) return t.profileNameRequired;
    if (text.length < 5) return t.profileNameMin;
    if (text.length > 100) return t.authNameMax;
    return null;
  }

  String? _validateEmail(String? value) {
    final t = AppStrings.of(context);
    final text = value?.trim() ?? '';
    if (text.isEmpty) return t.authEmailRequired;
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!regex.hasMatch(text)) return t.authEmailInvalid;
    if (text.length > 150) return t.authEmailMaxLength;
    return null;
  }

  String? _validatePassword(String? value) {
    final t = AppStrings.of(context);
    if (value == null || value.isEmpty) return t.authPasswordRequired;
    if (value.length < 8) return t.authPasswordMin;
    if (value.length > 72) return t.authPasswordMax;
    return null;
  }

  void _selectRole(String role) {
    setState(() {
      _role = role;
      _roleError = null;
    });
  }

  Future<void> _submit() async {
    final formValid = _formKey.currentState!.validate();

    if (_role == null) {
      setState(() => _roleError = AppStrings.of(context).authRoleRequired);
    }

    if (!formValid || _role == null) return;

    FocusScope.of(context).unfocus();

    final success = await ref
        .read(authNotifierProvider.notifier)
        .register(
          nama: _namaController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
          role: _role!,
        );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(AppStrings.of(context).authRegisterSuccess),
        ),
      );
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);
    final isLoading = authState.isLoading;
    final errorMessage = authState.errorMessage;
    final t = AppStrings.of(context);

    return AuthScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthHeader(
            title: t.authRegisterTitle,
            description: t.authRegisterDescription,
          ),
          const SizedBox(height: 28),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AuthField(
                  label: t.profileFullName,
                  controller: _namaController,
                  hintText: t.authNameHint,
                  textInputAction: TextInputAction.next,
                  validator: _validateNama,
                  enabled: !isLoading,
                ),
                const SizedBox(height: 16),
                AuthField(
                  label: t.profileEmail,
                  controller: _emailController,
                  hintText: t.authEmailHint,
                  keyboardType: TextInputType.emailAddress,
                  autocorrect: false,
                  textInputAction: TextInputAction.next,
                  validator: _validateEmail,
                  enabled: !isLoading,
                ),
                const SizedBox(height: 16),
                AuthField(
                  label: t.authPassword,
                  controller: _passwordController,
                  hintText: t.authPasswordHintRegister,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _submit(),
                  validator: _validatePassword,
                  enabled: !isLoading,
                  suffixIcon: AuthPasswordToggle(
                    hidden: _obscurePassword,
                    onPressed: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                  ),
                ),
                const SizedBox(height: 20),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    t.authChooseRole,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkText,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                AuthRoleOption(
                  title: t.authRoleHost,
                  description: t.authRoleHostDescription,
                  selected: _role == UserModel.roleHost,
                  onTap: () => _selectRole(UserModel.roleHost),
                ),
                const SizedBox(height: 10),
                AuthRoleOption(
                  title: t.authRoleTenant,
                  description: t.authRoleTenantDescription,
                  selected: _role == UserModel.roleTenant,
                  onTap: () => _selectRole(UserModel.roleTenant),
                ),
                if (_roleError != null) ...[
                  const SizedBox(height: 8),
                  AuthMessage(text: _roleError!),
                ],
                if (errorMessage != null) ...[
                  const SizedBox(height: 12),
                  AuthMessage(text: errorMessage),
                ],
                const SizedBox(height: 20),
                PrimaryButton(
                  label: t.authRegister,
                  isLoading: isLoading,
                  height: 52,
                  borderRadius: 14,
                  onPressed: _submit,
                ),
                const SizedBox(height: 20),
                AuthFooterLink(
                  label: t.authHasAccount,
                  actionLabel: t.authLoginLabel,
                  enabled: !isLoading,
                  onTap: () => context.go('/login'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
