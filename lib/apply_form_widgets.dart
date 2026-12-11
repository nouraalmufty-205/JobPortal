import 'package:flutter/material.dart';
import 'package:software/home_widget.dart';

// 1. الهيدر العلوي (pageBackground #21085B + بيانات الوظيفة + شعار الشركة)
class ApplyFormHeaderSection extends StatelessWidget {
  final String company;
  final String title;
  final Color logoBgColor;

  const ApplyFormHeaderSection({
    super.key,
    required this.company,
    required this.title,
    required this.logoBgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 243,
      color: const Color(0xFF21085B),
      padding: const EdgeInsets.only(top: 32, left: 30, right: 28),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // title (314x88)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  company,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 13,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    color: Colors.white,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // شعار الشركة
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: logoBgColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.donut_large, color: Colors.white, size: 48),
          ),
        ],
      ),
    );
  }
}

// 2. شريط العنوان وزر الرجوع (btnBack 48x48 + Apply Form)
class ApplyFormTopBar extends StatelessWidget {
  final VoidCallback onBack;

  const ApplyFormTopBar({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, left: 29, right: 28),
      child: Row(
        children: [
          // btnBack (48x48)
          InkWell(
            onTap: onBack,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFF0F0F0), width: 1),
              ),
              child: const Icon(
                Icons.arrow_back,
                size: 22,
                color: AppColors.textDark,
              ),
            ),
          ),
          const SizedBox(width: 24),
          const Text(
            'Apply Form',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 20,
              color: Color(0xFF000000),
              height: 1.0,
            ),
          ),
        ],
      ),
    );
  }
}

// 3. بانر رفع السيرة الذاتية (resumeBanner 319x69, border 2px #BBBBBB, icon 15x18 #40189D)
class ApplyFormResumeBanner extends StatelessWidget {
  final String? fileName;
  final VoidCallback onTap;

  const ApplyFormResumeBanner({super.key, this.fileName, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: CustomPaint(
          painter: _DashedBorderPainter(
            color: const Color(0xFFBBBBBB),
            strokeWidth: 2,
            radius: 20,
          ),
          child: Container(
            width: 319,
            height: 69,
            padding: const EdgeInsets.symmetric(horizontal: 22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  fileName ?? '+Upload Resume',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: fileName != null
                        ? AppColors.textDark
                        : const Color(0xFF757575),
                  ),
                ),
                const SizedBox(
                  width: 15,
                  height: 18,
                  child: Icon(
                    Icons.upload_file,
                    size: 18,
                    color: AppColors.primaryPurple,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double radius;

  _DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const double dashWidth = 6;
    const double dashSpace = 5;

    final RRect rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final Path path = Path()..addRRect(rrect);
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final double next = (distance + dashWidth).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 4. حقل إدخال نصي (input / inputActive: 319x64, Radius 50)
class ApplyFormInputField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final TextInputType keyboardType;
  final bool isActive;

  const ApplyFormInputField({
    super.key,
    required this.controller,
    required this.hintText,
    this.keyboardType = TextInputType.text,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: SizedBox(
        width: 319,
        height: 64,
        child: TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
            fontSize: 14,
            color: AppColors.textDark,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: Color(0xFF8E8E93),
            ),
            filled: true,
            fillColor: isActive ? Colors.white : const Color(0xFFF3F2F7),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 20,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50),
              borderSide: BorderSide(
                color: isActive ? AppColors.primaryPurple : Colors.transparent,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(50),
              borderSide: const BorderSide(
                color: AppColors.primaryPurple,
                width: 1.2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// 5. زر التقديم السفلي (318x64, Radius 50, #40189D)
class ApplyFormSubmitButton extends StatelessWidget {
  final VoidCallback onPressed;

  const ApplyFormSubmitButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 29),
      child: SizedBox(
        width: 318,
        height: 64,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryPurple,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
          ),
          child: const Text(
            'APPLY JOB',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 15,
              letterSpacing: 0.8,
            ),
          ),
        ),
      ),
    );
  }
}
