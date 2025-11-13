import 'package:flutter/material.dart';
import '../constants/app_sizes.dart';
import '../constants/app_style.dart';
import '../constants/color_constants.dart';

class NigiriCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final double price;
  final bool onTap;
  final Function(bool isAdded)? onChanged;

  const NigiriCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.price,
    this.onTap = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.width335,
      height: AppSizes.height180,
      padding: EdgeInsets.all(AppSizes.padding10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.radius16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: AppSizes.radius16),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radius12),
            child: Image.asset(
              imagePath,
              width: double.infinity,
              height: AppSizes.height100,
              fit: BoxFit.fitHeight,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppStyles.text14.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: AppSizes.height4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(price.toString(), style: AppStyles.text12),
                  GestureDetector(
                    onTap: () {
                      if (onChanged != null) {
                        onChanged!(!onTap);
                      }
                    },
                    child: Container(
                      width: AppSizes.width20,
                      height: AppSizes.height20,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor,
                        borderRadius: BorderRadius.circular(AppSizes.radius99),
                      ),
                      child: Icon(
                        onTap ? Icons.remove : Icons.add,
                        size: AppSizes.radius20,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
