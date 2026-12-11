import 'package:flutter/material.dart';
import 'package:software/apply_form_widgets.dart';
import 'package:software/home_widget.dart';

class ApplyFormScreen extends StatefulWidget {
  final String company;
  final String title;
  final Color logoBgColor;

  const ApplyFormScreen({
    super.key,
    this.company = 'Highspeed Studios',
    this.title = 'Senior Software Engineer',
    this.logoBgColor = const Color(0xFF1D9BF0),
  });

  @override
  State<ApplyFormScreen> createState() => _ApplyFormScreenState();
}

class _ApplyFormScreenState extends State<ApplyFormScreen> {
  final TextEditingController _nameController = TextEditingController(
    text: 'Henry Kanwil',
  );
  final TextEditingController _emailController = TextEditingController(
    text: 'henrykanwil@mail.com',
  );
  final TextEditingController _phoneController = TextEditingController();

  String? _uploadedResumeName;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF21085B),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // 1. الهيدر العلوي الداكن
              ApplyFormHeaderSection(
                company: widget.company,
                title: widget.title,
                logoBgColor: widget.logoBgColor,
              ),

              // 2. حاوية المحتوى السفلية (CONTENT)
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(minHeight: 599),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // شريط العنوان وزر الرجوع
                    ApplyFormTopBar(onBack: () => Navigator.pop(context)),
                    const SizedBox(height: 36),

                    // رفع السيرة الذاتية
                    ApplyFormResumeBanner(
                      fileName: _uploadedResumeName,
                      onTap: () {
                        setState(() {
                          _uploadedResumeName = 'Henry_Kanwil_Resume.pdf';
                        });
                      },
                    ),
                    const SizedBox(height: 19),

                    // حقل الاسم
                    ApplyFormInputField(
                      controller: _nameController,
                      hintText: 'Full name',
                    ),
                    const SizedBox(height: 18),

                    // حقل البريد الإلكتروني (inputActive)
                    ApplyFormInputField(
                      controller: _emailController,
                      hintText: 'Email address',
                      keyboardType: TextInputType.emailAddress,
                      isActive: true,
                    ),
                    const SizedBox(height: 18),

                    // حقل رقم الهاتف
                    ApplyFormInputField(
                      controller: _phoneController,
                      hintText: 'Phone number',
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 31),

                    // زر التقديم السفلي
                    ApplyFormSubmitButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Application submitted for ${widget.title}',
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 28),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
