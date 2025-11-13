import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oroshi/core.dart';
import 'main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MainNavigationScreen()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryColor,
      body: Column(
        children: [
          SizedBox(height: AppSizes.height350),
          Center(
            child: SvgPicture.asset(
              AppIcons.logo,
              width: AppSizes.width122,
              height: AppSizes.height52,
            ),
          ),
          SizedBox(height: AppSizes.height215),
          Padding(
            padding: EdgeInsets.only(right: AppSizes.padding30),
            child: Image.asset(
              AppAssets.sushi,
              width: AppSizes.width354,
              height:AppSizes.height192,
              fit: BoxFit.cover,
            ),
          ),
         ]
      ),
    );
  }
}
