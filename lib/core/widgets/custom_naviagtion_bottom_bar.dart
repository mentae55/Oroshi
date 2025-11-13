import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:oroshi/core.dart';
import '../constants/assets_constants.dart';
import '../constants/color_constants.dart';
import '../constants/app_sizes.dart';

class CustomBottomNavBar extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration:
      Duration(milliseconds: 300),
    );
  }

  @override
  void didUpdateWidget(covariant CustomBottomNavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _controller.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        height: AppSizes.bottomNavHeight,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: AppSizes.bottomNavShadowBlur,
              offset: Offset(0, -4.0),
            ),
          ],
        ),
        child: LayoutBuilder(builder: (context, constraints) {
          final double totalWidth = constraints.maxWidth;
          final int itemCount = 4;
          final double itemWidth = totalWidth / itemCount;

          final double indicatorThickness = 3.0;
          final double indicatorWidth = itemWidth * AppSizes.indicatorWidthFactor;

          final double indicatorLeft = (widget.selectedIndex * itemWidth) +
              (itemWidth - indicatorWidth) / 2;

          return Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedPositioned(
                duration:
                Duration(milliseconds:  300),
                curve: Curves.ease,
                left: indicatorLeft,
                top: -(indicatorThickness / 3),
                child: Container(
                  width: indicatorWidth,
                  height: indicatorThickness,
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor,
                    borderRadius:
                    BorderRadius.circular(indicatorThickness / 3),
                  ),
                ),
              ),

              // The nav items row
              Positioned.fill(
                child: Row(
                  children: [
                    _buildItem(
                      index: 0,
                      svgActive: AppIcons.homeActive,
                      svgInactive: AppIcons.homeInactive,
                      label: 'Home',
                    ),
                    _buildItem(
                      index: 1,
                      svgActive: AppIcons.menuActive,
                      svgInactive: AppIcons.menuInactive,
                      label: 'Menu',
                    ),
                    _buildItem(
                      index: 2,
                      svgActive: AppIcons.ordersActive,
                      svgInactive: AppIcons.ordersInactive,
                      label: 'Orders',
                    ),
                    _buildItem(
                      index: 3,
                      svgActive: AppIcons.profileActive,
                      svgInactive: AppIcons.profileInactive,
                      label: 'Profile',
                    ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Expanded _buildItem({
    required int index,
    required String svgActive,
    required String svgInactive,
    required String label,
  }) {
    final bool isSelected = index == widget.selectedIndex;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => widget.onItemTapped(index),
        child: Padding(
          padding: EdgeInsets.only(top: 8.0, bottom: 10.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                isSelected ? svgActive : svgInactive,
                width: AppSizes.radius24,
                height: AppSizes.radius24
              ),
              SizedBox(height: 6),
              Text(
                label,
                style: AppStyles.text12.copyWith(
                  color: isSelected ? AppColor.primaryColor : AppColor.greyColor,
                )
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
