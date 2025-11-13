import 'package:flutter/material.dart';
import '../constants/app_sizes.dart';
import '../constants/app_style.dart';
import '../constants/color_constants.dart';

class FoodCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final double rating;
  final int minutes;
  final VoidCallback? onFavoriteTap;
  final bool isFavorite;

  const FoodCard({
    Key? key,
    required this.imagePath,
    required this.title,
    required this.rating,
    required this.minutes,
    this.onFavoriteTap,
    this.isFavorite = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.width200,
      height: AppSizes.height180,
      padding: EdgeInsets.all(AppSizes.padding10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.radius16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: AppSizes.radius16,),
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
              fit: BoxFit.cover,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: AppStyles.text14.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  GestureDetector(
                    onTap: onFavoriteTap,
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: AppColor.primaryColor,
                      size: AppSizes.radius20,
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSizes.height4),
              Row(
                children: [
                  Icon(Icons.star, color: AppColor.primaryColor, size: AppSizes.radius16),
                  SizedBox(width: AppSizes.width4),
                  Text(
                    rating.toString(),
                    style: AppStyles.text12.copyWith(color: AppColor.greyColor),
                  ),
                  SizedBox(width: AppSizes.width6),
                  Text(
                    '• ${minutes} mins',
                    style: AppStyles.text12.copyWith(color: AppColor.greyColor),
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