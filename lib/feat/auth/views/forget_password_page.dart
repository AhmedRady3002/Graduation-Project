import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:zero_waste/common/utils/build_context_x.dart';
import 'package:zero_waste/common/widgets/app_button.dart';
import 'package:zero_waste/feat/auth/views/sign_in_page.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;
Future<void> _resetPassword() async {
  if (_emailController.text.isEmpty) {
    setState(() {
      _errorMessage = 'يرجى إدخال البريد الإلكتروني';
    });
    return;
  }

  setState(() {
    _isLoading = true;
    _errorMessage = null;
  });

  try {
    // محاولة إرسال رابط إعادة تعيين كلمة المرور
    await FirebaseAuth.instance.sendPasswordResetEmail(
      email: _emailController.text.trim(),
    );

    // رسالة تأكيد
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم إرسال رابط إعادة تعيين كلمة المرور إلى بريدك الإلكتروني')),
    );
    Navigator.pop(context);  // العودة إلى صفحة تسجيل الدخول

  } on FirebaseAuthException catch (e) {
    // في حالة حدوث خطأ (مثل البريد الإلكتروني غير موجود)
    if (e.code == 'user-not-found') {
      setState(() {
        _errorMessage = 'البريد الإلكتروني غير مسجل. يرجى التحقق من البريد الإلكتروني المدخل.';
      });
    } else {
      setState(() {
        _errorMessage = e.message;
      });
    }
  } catch (e) {
    setState(() {
      _errorMessage = 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';
    });
  } finally {
    setState(() {
      _isLoading = false;
    });
  }
}

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f6f6),
      body: Column(
        children: [
          Image.asset(
            'assets/logo_rb.png',
            height: 250,
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: context.colorScheme.primary,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    Text("إعادة تعيين كلمة المرور",
                        style: context.textTheme.headlineLarge?.copyWith()),
                    const SizedBox(height: 30),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(hintText: 'البريد الإلكتروني'),
                    ),
                    const SizedBox(height: 30),
                    if (_errorMessage != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: Text(
                          _errorMessage!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    _isLoading
                        ? const CircularProgressIndicator()
                        : AppButton(
                            color: context.colorScheme.tertiary,
                            textColor: Colors.black,
                            onPressed: _resetPassword,
                            label: 'إعادة تعيين كلمة المرور',
                          ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                               TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const SignInPage()),
                            );
                          },
                          child: Text(
                            'تسجيل الدخول',
                            style: TextStyle(
                              color: context.colorScheme.tertiary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                  
                        const Text(
                          "تذكر كلمة المرور؟",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                     ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
