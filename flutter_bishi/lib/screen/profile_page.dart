import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../widget/user_header.dart';
import '../widget/data_section.dart';
import '../widget/enterprise_section.dart';
import '../widget/menu_item.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void _showDevPage(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: Text(title),
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 0,
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.construction, size: 80.w, color: Colors.grey),
                SizedBox(height: 20.h),
                Text(
                  '快马加鞭开发中',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10.h),
                Text(
                  '敬请期待',
                  style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFCE4E4),
      child: SafeArea(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 80.h),
                  child: const DataSection(),
                ),
                const UserHeader(),
              ],
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20.r),
                  ),
                ),
                child: ListView(
                  padding: EdgeInsets.all(16.w),
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: const EnterpriseSection(),
                        ),
                        Positioned(
                          top: 0,
                          left: 0,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFD32D3E),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12.r),
                                topRight: Radius.circular(0),
                                bottomRight: Radius.circular(10.r),
                                bottomLeft: Radius.circular(0),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(
                                  'assets/icons/image (1).svg',
                                  width: 14.w,
                                  height: 14.w,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  '我的企业',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Column(
                        children: [
                          MenuItem(
                            iconPath: 'assets/icons/邀请好友.svg',
                            title: '邀请好友',
                            onTap: () => _showDevPage(context, '邀请好友'),
                          ),
                          MenuItem(
                            iconPath: 'assets/icons/常用联系人.svg',
                            title: '常用乘车人',
                            onTap: () => _showDevPage(context, '常用乘车人'),
                          ),
                          MenuItem(
                            iconPath: 'assets/icons/发票中心.svg',
                            title: '发票中心',
                            onTap: () => _showDevPage(context, '发票中心'),
                          ),
                          MenuItem(
                            iconPath: 'assets/icons/客服.svg',
                            title: '客服',
                            onTap: () => _showDevPage(context, '客服'),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: MenuItem(
                        iconPath: 'assets/icons/退出登录.svg',
                        title: '退出登录',
                        onTap: () => _showDevPage(context, '退出登录'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
