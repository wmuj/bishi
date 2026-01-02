import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screen/webview_page.dart';

class EnterpriseSection extends StatelessWidget {
  const EnterpriseSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _EnterpriseItem(
            iconPath: 'assets/icons/线路申请.svg',
            label: '线路申请',
            url: 'https://www.baidu.com',
          ),
          _EnterpriseItem(
            iconPath: 'assets/icons/我的消息.svg',
            label: '我的消息',
            url: 'https://www.google.com',
          ),
          _EnterpriseItem(
            iconPath: 'assets/icons/验票记录.svg',
            label: '验票记录',
            url: 'https://cn.bing.com',
          ),
          _EnterpriseItem(
            iconPath: 'assets/icons/失物招领.svg',
            label: '失物招领',
            url: 'https://x.com',
          ),
        ],
      ),
    );
  }
}

class _EnterpriseItem extends StatelessWidget {
  final String iconPath;
  final String label;
  final String url;

  const _EnterpriseItem({
    required this.iconPath,
    required this.label,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        print('Opening URL: $url');
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WebViewPage(url: url, title: label),
          ),
        );
      },

      child: Column(
        children: [
          Container(
            width: 60.w,
            height: 60.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: SvgPicture.asset(
                iconPath,
                colorFilter: ColorFilter.mode(
                  Colors.grey.shade700,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }
}
