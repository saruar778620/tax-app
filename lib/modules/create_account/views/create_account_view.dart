import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/widgets/app_logo.dart';
import '../../../core/widgets/primary_button.dart';
import '../controllers/create_account_controller.dart';
import '../widgets/create_account_fields.dart';

class CreateAccountView extends StatefulWidget {
  const CreateAccountView({super.key});

  @override
  State<CreateAccountView> createState() => _CreateAccountViewState();
}

class _CreateAccountViewState extends State<CreateAccountView> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  late final CreateAccountController _accountController;

  @override
  void initState() {
    super.initState();
    _accountController = Get.find<CreateAccountController>();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submitCreateAccount() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      AppSnackbar.showError(
        title: 'Create account',
        message: 'Please fix the errors in the form.',
      );
      return;
    }
    _accountController.createAccount(
      fullName: _fullNameController.text,
      email: _emailController.text,
      phone: _phoneController.text,
      password: _passwordController.text,
      confirmPassword: _confirmPasswordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppAssets.loginBackground),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: GetBuilder<CreateAccountController>(
                      builder: (accountController) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Form(
                          key: _formKey,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 10),
                              const AppLogo(width: 88, assetPath: AppAssets.splashLogo),
                              SizedBox(height: constraints.maxHeight * 0.12),
                              _welcomeHeading(),
                              const SizedBox(height: 22),
                              CreateAccountFields(
                                fullNameController: _fullNameController,
                                emailController: _emailController,
                                phoneController: _phoneController,
                                passwordController: _passwordController,
                                confirmPasswordController: _confirmPasswordController,
                                countryCode: accountController.countryCode,
                                onCountryChanged: accountController.updateCountryCode,
                                isPasswordVisible: accountController.isPasswordVisible,
                                isConfirmPasswordVisible:
                                    accountController.isConfirmPasswordVisible,
                                onPasswordVisibilityPressed:
                                    accountController.togglePasswordVisibility,
                                onConfirmPasswordVisibilityPressed:
                                    accountController.toggleConfirmPasswordVisibility,
                              ),
                              const SizedBox(height: 15),
                              PrimaryButton(
                                label: accountController.isLoading
                                    ? 'Creating account...'
                                    : 'Create Account',
                                height: 35,
                                onPressed: accountController.isLoading
                                    ? () {}
                                    : _submitCreateAccount,
                              ),
                              const SizedBox(height: 12),
                              _loginPrompt(accountController),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _welcomeHeading() => const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'GET STARTED',
            style: TextStyle(
              color: AppColors.cyan,
              fontSize: 8,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
            ),
          ),
          SizedBox(height: 7),
          Text(
            'Create your account',
            style: TextStyle(
              color: AppColors.ink,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      );

  Widget _loginPrompt(CreateAccountController accountController) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Already have an account? ',
            style: TextStyle(color: AppColors.grey, fontSize: 10),
          ),
          GestureDetector(
            onTap: accountController.openLogin,
            child: const Text(
              'Log in',
              style: TextStyle(
                color: AppColors.cyan,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      );
}
