import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../utils/app_colors.dart';
import '../../utils/app_images.dart';
import '../provider/auth_provider.dart';

class NewBottomBar extends StatelessWidget {
  NewBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      // key: scaffoldKey,
      // endDrawer: DrawerScreen(),
      body: Consumer<AuthProvider>(
        builder: (context, v, child) => Stack(
          children: [
            v.pages[v.myCurrentIndex],
            Positioned(
              bottom: 5,
              left: 15,
              right: 15,
              child: SafeArea(
                child: Container(
                  decoration: BoxDecoration(color: AppColors.primaryColor, borderRadius: BorderRadius.circular(15)),
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommonBottomTab(
                        title: "Home",
                        isSelected: v.myCurrentIndex == 0,
                        image: v.myCurrentIndex == 0 ? AppImages.selectHome : AppImages.home,
                        onTap: () => v.changePage(0),
                      ),
                      CommonBottomTab(
                        title: "Order",
                        isSelected: v.myCurrentIndex == 1,
                        image: v.myCurrentIndex == 1 ? AppImages.selectOrder : AppImages.order,
                        onTap: () => v.changePage(1),
                      ),
                      CommonBottomTab(
                        title: "Summary",
                        isSelected: v.myCurrentIndex == 2,
                        image: v.myCurrentIndex == 2 ? AppImages.summary : AppImages.selectSummary,
                        onTap: () => v.changePage(2),
                      ),
                      CommonBottomTab(
                        title: "Profile",
                        isSelected: v.myCurrentIndex == 3,
                        image: v.myCurrentIndex == 3 ? AppImages.profiles : AppImages.selectProfile,
                        onTap: () => v.changePage(3),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CommonBottomTab extends StatelessWidget {
  final String title;
  final String image;
  final bool isSelected;
  final void Function()? onTap;

  const CommonBottomTab({super.key, required this.title, required this.isSelected, required this.image, this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        child: isSelected
            ? Container(
                padding: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                decoration: BoxDecoration(color: AppColors.green, borderRadius: BorderRadius.circular(10)),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [SvgPicture.asset(image), Text(title, style: const TextStyle(color: AppColors.white))],
                ),
              )
            : Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [SvgPicture.asset(image), Text(title, style: const TextStyle(color: AppColors.black))],
                ),
              ),
      );
}
