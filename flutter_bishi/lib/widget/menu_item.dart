import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MenuItem extends StatelessWidget {
  final String iconPath;
  final String title;
  final VoidCallback? onTap;

  const MenuItem({
    super.key,
    required this.iconPath,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        // color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: ListTile(
        leading: SvgPicture.asset(
          iconPath,
          width: 24.w,
          height: 24.w,
          colorFilter: ColorFilter.mode(Colors.grey.shade700, BlendMode.srcIn),
        ),
        title: Text(title),
        trailing: Icon(Icons.chevron_right, color: Colors.grey.shade400),
        onTap: onTap ?? () {},
      ),
    );
  }
}
