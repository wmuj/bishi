import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DataSection extends StatelessWidget {
  const DataSection({super.key});
  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: NotchRectClipper(
        notchWidth: 70.w,
        notchHeight: 18.h,
        radius: 16.r,
        slopeOffset: 30.w,
      ),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        padding: EdgeInsets.all(20.w),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _DataItem(value: '980元', label: '余额'),
            _DataItem(value: '20张', label: '优惠券'),
            _DataItem(value: '1张', label: '出行月卡'),
          ],
        ),
      ),
    );
  }
}

class NotchRectClipper extends CustomClipper<Path> {
  final double notchWidth;
  final double notchHeight;
  final double radius;
  final double slopeOffset;

  NotchRectClipper({
    required this.notchWidth,
    required this.notchHeight,
    required this.radius,
    required this.slopeOffset,
  });

  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(notchWidth + radius, 0);

    // 顶边
    path.lineTo(size.width - radius, 0);
    path.quadraticBezierTo(size.width, 0, size.width, radius);

    // 右边
    path.lineTo(size.width, size.height - radius);
    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width - radius,
      size.height,
    );

    // 底边
    path.lineTo(radius, size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height - radius);

    // 左边（重点：绕过缺口）
    path.lineTo(0, notchHeight + radius);
    path.quadraticBezierTo(0, notchHeight, radius, notchHeight);

    path.lineTo(notchWidth, notchHeight);
    path.lineTo(notchWidth + slopeOffset, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _DataItem extends StatelessWidget {
  final String value;
  final String label;

  const _DataItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600),
        ),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 1.w, height: 30.h, color: Colors.grey.shade300);
  }
}
