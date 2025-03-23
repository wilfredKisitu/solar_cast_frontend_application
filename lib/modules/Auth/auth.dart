// ✅ LoginScreen must be StatefulWidget to handle TabController correctly
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:solarcast_frontend/Providers/auth_provider.dart';
import 'package:solarcast_frontend/Providers/create_user_provider.dart';
import 'package:solarcast_frontend/Themes/colors.dart';
import 'package:solarcast_frontend/Themes/text_style.dart';
import 'package:solarcast_frontend/common/custom_button.dart';
import 'package:solarcast_frontend/common/custom_textfield.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TabController tabController = TabController(
      length: 2,
      vsync: Navigator.of(context),
    );

    return Scaffold(
      backgroundColor: AppColor.primaryWhite,
      appBar: AppBar(
        backgroundColor: AppColor.primaryWhite,
        title: Image.asset('assets/images/logo_small.png', height: 40),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 30, 20, 5),
              child: Text(
                'Welcome to Solarcast',
                style: AppTextStyles.heading1,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(30, 5, 30, 20),
              child: Text(
                'Sign up or log in to gain insights into your solar power predictions and make proactive decisions for sustainable energy use.',
                style: AppTextStyles.heading2,
                textAlign: TextAlign.center,
              ),
            ),
            Column(
              children: [
                TabBar(
                  controller: tabController,
                  tabs: const [Tab(text: "Login"), Tab(text: "Signup")],
                ),
                SizedBox(
                  height: 700,
                  child: TabBarView(
                    controller: tabController,
                    children: [LoginTab(), SignupTab()],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class LoginTab extends ConsumerWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  LoginTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        // Email
        Center(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18.0, 30, 18, 0),
            child: CustomTextField(
              controller: emailController,
              hintText: 'Enter your email',
              prefixIcon: Icons.email,
              obscureText: false,
            ),
          ),
        ),
        // Password
        Center(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
            child: CustomTextField(
              controller: passwordController,
              hintText: 'Enter your password',
              prefixIcon: Icons.lock,
              obscureText: true,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20.0, 0, 20, 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [Text('Forgot Password?', textAlign: TextAlign.left)],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(18.0),
          child: Center(
            child: CustomButton(
              text: 'Login',
              onPressed: () async {
                final email = emailController.text.trim();
                final password = passwordController.text.trim();
                if (email.isEmpty || password.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter email and password'),
                    ),
                  );
                  return;
                }
                final authNotifier = ref.read(authProvider.notifier);
                await authNotifier.login(email, password);
                final authState = ref.read(authProvider);
                if (authState.hasError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(authState.error.toString())),
                  );
                } else if (authState.value != null) {
                  context.go('/main');
                }
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(30.0, 10, 30, 30),
          child: Text(
            'By signing up you agree to our Terms of Service and Privacy Policy',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class SignupTab extends ConsumerWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController nameController = TextEditingController();

  SignupTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        // Name
        Padding(
          padding: const EdgeInsets.fromLTRB(18.0, 30, 18, 0),
          child: CustomTextField(
            controller: nameController,
            hintText: 'Enter your name',
            prefixIcon: Icons.person,
            obscureText: false,
          ),
        ),
        // Email
        Padding(
          padding: const EdgeInsets.fromLTRB(18.0, 10, 18, 0),
          child: CustomTextField(
            controller: emailController,
            hintText: 'Enter your email',
            prefixIcon: Icons.email,
            obscureText: false,
          ),
        ),
        // Password
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
          child: CustomTextField(
            controller: passwordController,
            hintText: 'Enter your password',
            prefixIcon: Icons.lock,
            obscureText: true,
          ),
        ),
        // Confirm Password
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
          child: CustomTextField(
            controller: confirmPasswordController,
            hintText: 'Confirm password',
            prefixIcon: Icons.lock,
            obscureText: true,
          ),
        ),

        // Signup Button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: CustomButton(
            text: 'Signup',
            onPressed: () async {
              final name = nameController.text.trim();
              final email = emailController.text.trim();
              final password = passwordController.text.trim();
              final confirmPassword = confirmPasswordController.text.trim();

              if (name.isEmpty ||
                  email.isEmpty ||
                  password.isEmpty ||
                  confirmPassword.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please fill all fields')),
                );
                return;
              }
              if (password != confirmPassword) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Passwords do not match')),
                );
                return;
              }

              final authNotifier = ref.read(createUserProvider.notifier);
              await authNotifier.createUser(name, email, password);
              final authState = ref.read(createUserProvider);

              if (authState.hasError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(authState.error.toString())),
                );
              } else if (authState.value != null) {
                context.go('/main');
              }
            },
          ),
        ),

        // Terms & Conditions
        Padding(
          padding: const EdgeInsets.fromLTRB(30.0, 5, 30, 30),
          child: Text(
            'By signing up you agree to our Terms of Service and Privacy Policy',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
