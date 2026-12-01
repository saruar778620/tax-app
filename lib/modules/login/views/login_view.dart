import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/app_validators.dart';
import '../../../core/widgets/app_logo.dart';
import '../../../core/widgets/primary_button.dart';
import '../controllers/login_controller.dart';
import '../widgets/login_input_field.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  late final LoginController _loginController;

  @override
  void initState() {
    super.initState();
    _loginController = Get.find<LoginController>();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitLogin() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      AppSnackbar.showError(
        title: 'Login',
        message: 'Please fix the errors in the form.',
      );
      return;
    }
    _loginController.submitLogin(
      email: _emailController.text,
      password: _passwordController.text,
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
                    child: GetBuilder<LoginController>(
                      builder: (loginController) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Form(
                          key: _formKey,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 36),
                              const AppLogo(
                                width: 108,
                                assetPath: AppAssets.splashLogo,
                              ),
                              const SizedBox(height: 32),
                              _welcomeHeading(),
                              const SizedBox(height: 24),
                              LoginInputField(
                                label: 'Email Address',
                                hint: 'Enter Your Email',
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) =>
                                    AppValidators.validateEmail(value ?? ''),
                              ),
                              const SizedBox(height: 14),
                              LoginInputField(
                                label: 'Password',
                                hint: 'Enter Your Password',
                                controller: _passwordController,
                                obscureText: !loginController.isPasswordVisible,
                                onVisibilityPressed:
                                    loginController.togglePasswordVisibility,
                                validator: (value) =>
                                    AppValidators.validatePassword(value ?? ''),
                              ),
                              const SizedBox(height: 6),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: loginController.openForgotPassword,
                                  style: TextButton.styleFrom(
                                    minimumSize: Size.zero,
                                    padding: const EdgeInsets.symmetric(vertical: 8),
                                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: const Text(
                                    'Forgot password?',
                                    style: TextStyle(color: AppColors.blue, fontSize: 10),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              PrimaryButton(
                                label: loginController.isLoading
                                    ? 'Logging in...'
                                    : 'Log In',
                                height: 42,
                                onPressed: loginController.isLoading
                                    ? () {}
                                    : _submitLogin,
                              ),
                              const SizedBox(height: 12),
                              _registerPrompt(loginController),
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
            'WELCOME BACK',
            style: TextStyle(
              color: AppColors.cyan,
              fontSize: 8,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
            ),
          ),
          SizedBox(height: 7),
          Text(
            'Log in to TaxRelief',
            style: TextStyle(
              color: AppColors.ink,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      );

  Widget _registerPrompt(LoginController loginController) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Don't have an account? ",
            style: TextStyle(color: AppColors.grey, fontSize: 10),
          ),
          GestureDetector(
            onTap: loginController.openCreateAccount,
            child: const Text(
              'Register',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      );
}
