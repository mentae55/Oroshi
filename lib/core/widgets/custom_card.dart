import 'package:flutter/material.dart';
import '../constants/app_sizes.dart';
import '../constants/app_style.dart';
import '../constants/assets_constants.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppSizes.padding8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: AppSizes.width80,
            height: AppSizes.height70,
            child: Card(
              shadowColor: Colors.grey[300],
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.radius16),
              ),
              child: Column(
                children: [
                  Image(
                    image: AssetImage(AppAssets.nigiri),
                    width: AppSizes.width35,
                    height: AppSizes.height35,
                  ),
                  Text("Nigiri", style: AppStyles.text12),
                ],
              ),
            ),
          ),
          SizedBox(
            width: AppSizes.width80,
            height: AppSizes.height70,
            child: Card(
              shadowColor: Colors.grey[300],
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.radius16),
              ),
              child: Column(
                children: [
                  Image(
                    image: AssetImage(AppAssets.sashimi),
                    width: AppSizes.width35,
                    height: AppSizes.height35,
                  ),
                  Text("Sashimi", style: AppStyles.text12),
                ],
              ),
            ),
          ),
          SizedBox(
            width: AppSizes.width80,
            height: AppSizes.height70,
            child: Card(
              shadowColor: Colors.grey[300],
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.radius16),
              ),
              child: Column(
                children: [
                  Image(
                    image: AssetImage(AppAssets.bento),
                    width: AppSizes.width35,
                    height: AppSizes.height35,
                  ),
                  Text("Bento", style: AppStyles.text12),
                ],
              ),
            ),
          ),
          SizedBox(
            width: AppSizes.width80,
            height: AppSizes.height70,
            child: Card(
              shadowColor: Colors.grey[300],
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.radius16),
              ),
              child: Column(
                children: [
                  Image(
                    image: AssetImage(AppAssets.maki),
                    width: AppSizes.width35,
                    height: AppSizes.height35,
                  ),
                  Text("Maki", style: AppStyles.text12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
