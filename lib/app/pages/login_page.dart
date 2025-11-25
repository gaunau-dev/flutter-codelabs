import 'package:flt_codelab/app/presentation/components/app_button.dart';
import 'package:flt_codelab/app/presentation/components/custom_textfield.dart';
import 'package:flt_codelab/app/presentation/core/constants.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  // Thêm controller
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        // 1. Bọc nội dung bằng SingleChildScrollView để cho phép cuộn
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          scrollDirection: Axis.vertical,
          child: Container(
            // Thêm chiều cao tối thiểu để căn giữa trên màn hình lớn
            constraints: BoxConstraints(
              minHeight:
                  MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.top -
                  MediaQuery.of(context).padding.bottom,
            ),
            child: Padding(
              // 2. Thêm padding để nội dung không bị sát viền
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Logo
                  Text(
                    AppConstants.appTitle,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                  ),

                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                      side: BorderSide(
                        style: BorderStyle.none,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsetsGeometry.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      child: Column(
                        spacing: 16,
                        children: [
                          // login form (Ví dụ với TextField)
                          CustomTextField(
                            controller: _emailController,
                            labelText: 'Email',
                            hintText: 'your.email@domain.com',
                            prefixIcon: Icon(Icons.email_outlined),
                          ),

                          CustomTextField(
                            controller: _passwordController,
                            labelText: 'Password',
                            obscureText: true,
                            prefixIcon: Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              icon: Icon(
                                Icons.visibility_off_outlined,
                                size: 18,
                              ),
                              onPressed: () {
                                // Thêm logic để ẩn/hiện mật khẩu
                              },
                            ),
                          ),

                          // Login button
                          AppButton(
                            label: 'Đăng nhập',
                            onPressed: () {
                              Navigator.pushNamed(context, '/home');
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Forgot password link

                  // social media login options: google, facebook, apple

                  // new user? sign up link
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account?"),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/signup');
                        },
                        child: const Text('Sign Up'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
