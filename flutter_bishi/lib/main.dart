import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'screen/profile_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: const Color(0xFFF5F5F5),
          ),
          home: child,
        );
      },
      child: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _currentIndex == 3
          ? const ProfilePage()
          : Center(
              child: Text('页面开发中，敬请期待', style: TextStyle(fontSize: 16.sp)),
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/首页.svg',
              width: 24.w,
              height: 24.w,
            ),
            activeIcon: SvgPicture.asset(
              'assets/icons/首页_after.svg',
              width: 24.w,
              height: 24.w,
            ),
            label: '首页',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/行程.svg',
              width: 24.w,
              height: 24.w,
            ),
            activeIcon: SvgPicture.asset(
              'assets/icons/行程_after.svg',
              width: 24.w,
              height: 24.w,
            ),
            label: '行程',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/收藏.svg',
              width: 24.w,
              height: 24.w,
            ),
            activeIcon: SvgPicture.asset(
              'assets/icons/收藏_after.svg',
              width: 24.w,
              height: 24.w,
            ),
            label: '收藏',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/个人中心.svg',
              width: 24.w,
              height: 24.w,
            ),
            activeIcon: SvgPicture.asset(
              'assets/icons/个人中心_after.svg',
              width: 24.w,
              height: 24.w,
            ),
            label: '个人中心',
          ),
        ],
      ),
    );
  }
}
