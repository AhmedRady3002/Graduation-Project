import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:zero_waste/common/utils/build_context_x.dart';
import 'package:zero_waste/common/widgets/app_button.dart';
import 'package:zero_waste/feat/auth/views/sign_in_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  bool isFarmer = true;

  final _nameController = TextEditingController();
  final _nationalIdController = TextEditingController();
  final _taxIdController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _nameFocus = FocusNode();
  final _nationalIdFocus = FocusNode();
  final _taxIdFocus = FocusNode();
  final _addressFocus = FocusNode();
  final _phoneFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmPasswordFocus = FocusNode();

  @override
  void dispose() {
    _nameController.dispose();
    _nationalIdController.dispose();
    _taxIdController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();

    _nameFocus.dispose();
    _nationalIdFocus.dispose();
    _taxIdFocus.dispose();
    _addressFocus.dispose();
    _phoneFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmPasswordFocus.dispose();

    super.dispose();
  }

  Future<void> register() async {
    if (_formKey.currentState!.validate()) {
      try {
        final UserCredential userCredential =
            await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );

        final uid = userCredential.user!.uid;

        final data = {
          'id': uid,
          'name': _nameController.text.trim(),
          'email': _emailController.text.trim(),
          'phone': _phoneController.text.trim(),
          'address': _addressController.text.trim(),
          'accountType': isFarmer ? 'فلاح' : 'مصنع',
          'createdAt': FieldValue.serverTimestamp(),
          if (isFarmer) 'nationalId': _nationalIdController.text.trim(),
          if (!isFarmer) 'taxId': _taxIdController.text.trim(),
        };

        await FirebaseFirestore.instance
            .collection(isFarmer ? 'users' : 'factories')
            .doc(uid)
            .set(data);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تم إنشاء الحساب بنجاح')),
        );
        Navigator.pop(context);
      } on FirebaseAuthException catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message ?? 'حدث خطأ')),
        );
      }
    }
  }

  InputDecoration inputDecoration(String label) {
    return InputDecoration(
      hintText: label,
      border: const OutlineInputBorder(),
    );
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
              child: Column(
                children: [
                  Text(
                    "إنشاء حساب جديد",
                    style: Theme.of(context)
                        .textTheme
                        .headlineLarge
                        ?.copyWith(color: Colors.black),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ChoiceChip(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 50, vertical: 10),
                        label: const Text('فلاح'),
                        selected: isFarmer,
                        onSelected: (_) => setState(() => isFarmer = true),
                      ),
                      const SizedBox(width: 10),
                      ChoiceChip(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 50, vertical: 10),
                        label: const Text('مصنع'),
                        selected: !isFarmer,
                        onSelected: (_) => setState(() => isFarmer = false),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            TextFormField(
                              controller: _nameController,
                              focusNode: _nameFocus,
                              textDirection: TextDirection.rtl,
                              textInputAction: TextInputAction.next,
                              onFieldSubmitted: (_) =>
                                  FocusScope.of(context).requestFocus(
                                      isFarmer ? _nationalIdFocus : _taxIdFocus),
                              decoration: inputDecoration(
                                  isFarmer ? 'الاسم الكامل' : 'اسم المصنع'),
                              validator: (value) =>
                                  value!.isEmpty ? 'هذا الحقل مطلوب' : null,
                            ),
                            const SizedBox(height: 16),

                            if (isFarmer)
                              TextFormField(
                                controller: _nationalIdController,
                                focusNode: _nationalIdFocus,
                                textDirection: TextDirection.rtl,
                                textInputAction: TextInputAction.next,
                                keyboardType: TextInputType.number,
                                onFieldSubmitted: (_) => FocusScope.of(context)
                                    .requestFocus(_addressFocus),
                                decoration: inputDecoration('الرقم القومي'),
                                validator: (value) =>
                                    value!.isEmpty ? 'هذا الحقل مطلوب' : null,
                              ),

                            if (!isFarmer)
                              TextFormField(
                                controller: _taxIdController,
                                focusNode: _taxIdFocus,
                                textDirection: TextDirection.rtl,
                                textInputAction: TextInputAction.next,
                                keyboardType: TextInputType.number,
                                onFieldSubmitted: (_) => FocusScope.of(context)
                                    .requestFocus(_addressFocus),
                                decoration: inputDecoration('الرقم الضريبي'),
                                validator: (value) =>
                                    value!.isEmpty ? 'هذا الحقل مطلوب' : null,
                              ),

                            const SizedBox(height: 16),
                            TextFormField(
                              controller: _addressController,
                              focusNode: _addressFocus,
                              textDirection: TextDirection.rtl,
                              textInputAction: TextInputAction.next,
                              onFieldSubmitted: (_) =>
                                  FocusScope.of(context).requestFocus(_phoneFocus),
                              decoration: inputDecoration('العنوان'),
                              validator: (value) =>
                                  value!.isEmpty ? 'هذا الحقل مطلوب' : null,
                            ),
                            const SizedBox(height: 16),

                            TextFormField(
                              controller: _phoneController,
                              focusNode: _phoneFocus,
                              textDirection: TextDirection.rtl,
                              textInputAction: TextInputAction.next,
                              keyboardType: TextInputType.phone,
                              onFieldSubmitted: (_) =>
                                  FocusScope.of(context).requestFocus(_emailFocus),
                              decoration: inputDecoration('رقم الهاتف'),
                              validator: (value) =>
                                  value!.isEmpty ? 'هذا الحقل مطلوب' : null,
                            ),
                            const SizedBox(height: 16),

                            TextFormField(
                              controller: _emailController,
                              focusNode: _emailFocus,
                              textDirection: TextDirection.rtl,
                              textInputAction: TextInputAction.next,
                              keyboardType: TextInputType.emailAddress,
                              onFieldSubmitted: (_) => FocusScope.of(context)
                                  .requestFocus(_passwordFocus),
                              decoration: inputDecoration('البريد الإلكتروني'),
                              validator: (value) =>
                                  value!.isEmpty ? 'هذا الحقل مطلوب' : null,
                            ),
                            const SizedBox(height: 16),

                            TextFormField(
                              controller: _passwordController,
                              focusNode: _passwordFocus,
                              textDirection: TextDirection.rtl,
                              textInputAction: TextInputAction.next,
                              obscureText: true,
                              onFieldSubmitted: (_) => FocusScope.of(context)
                                  .requestFocus(_confirmPasswordFocus),
                              decoration: inputDecoration('كلمة المرور'),
                              validator: (value) =>
                                  value!.isEmpty ? 'هذا الحقل مطلوب' : null,
                            ),
                            const SizedBox(height: 16),

                            TextFormField(
                              controller: _confirmPasswordController,
                              focusNode: _confirmPasswordFocus,
                              textDirection: TextDirection.rtl,
                              obscureText: true,
                              decoration:
                                  inputDecoration('تأكيد كلمة المرور'),
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'هذا الحقل مطلوب';
                                } else if (value != _passwordController.text) {
                                  return 'كلمة المرور غير متطابقة';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 20),

                            AppButton(
                              color: context.colorScheme.tertiary,
                              textColor: Colors.black,
                              onPressed: () => register(),
                              label: 'إنشاء الحساب',
                            ),
                              Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                       TextButton(
                        onPressed: () {
                          // Navigate to login page
                           Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => const SignInPage()),
                                  );
                        },
                        child: const Text('تسجيل الدخول',  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),),
                      ),
                      const Text("عندك حساب؟"),
                     
                    ],),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
