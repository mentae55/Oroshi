import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oroshi/core.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    double totalPrice = 0;
    List<bool> isAdded = [false, false, false, false];

    List<Map<String, dynamic>> items = [
      {'image': AppAssets.salmonNigiriSet, 'title': 'Salmon Nigiri Set', 'price': 12.50},
      {'image': AppAssets.makiRoll, 'title': 'Maki Roll', 'price': 10.00},
      {'image': AppAssets.salmonSashimi, 'title': 'Salmon Sashimi', 'price': 14.00},
      {'image': AppAssets.deluxeBento, 'title': 'Deluxe Bento', 'price': 14.00},
    ];

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  height: AppSizes.height355,
                  width: AppSizes.width375,
                  decoration: BoxDecoration(color: AppColor.whiteColor),
                ),
                Container(
                  height: AppSizes.height275,
                  width: AppSizes.width375,
                  decoration: BoxDecoration(color: AppColor.orangeLightColor),
                ),
                Positioned(
                  top: AppSizes.height60,
                  left: AppSizes.width20,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColor.whiteColor,
                      borderRadius: BorderRadius.circular(AppSizes.radius99),
                    ),
                    child: IconButton(
                      iconSize: AppSizes.radius24,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back_rounded,
                        color: AppColor.blackColor,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: AppSizes.height60,
                  right: AppSizes.width20,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColor.whiteColor,
                      borderRadius: BorderRadius.circular(AppSizes.radius99),
                    ),
                    child: IconButton(
                      iconSize: AppSizes.radius24,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: SvgPicture.asset(
                        AppIcons.fav,
                        width: AppSizes.radius24,
                        height: AppSizes.radius24,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: AppSizes.height10,
                  left: AppSizes.width20,
                  child: Image.asset(AppAssets.background),
                ),
                Positioned(
                  top: AppSizes.height192,
                  right: AppSizes.width20,
                  child: SizedBox(
                    width: AppSizes.width335,
                    child: Card(
                      color: AppColor.whiteColor,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSizes.radius12),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(AppSizes.padding16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Sakura Sushi', style: AppStyles.text20),
                                Text(
                                  '\$\$',
                                  style: AppStyles.text14.copyWith(
                                    color: AppColor.primaryColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: AppSizes.height8),
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: AppColor.primaryColor,
                                  size: AppSizes.radius16,
                                ),
                                SizedBox(width: AppSizes.width4),
                                Text(
                                  '4.8',
                                  style: AppStyles.text14.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColor.blackColor,
                                  ),
                                ),
                                SizedBox(width: AppSizes.width4),
                                Text('(1.2K reviews)', style: AppStyles.text14),
                                SizedBox(width: AppSizes.width8),
                                Text('•', style: AppStyles.text14),
                                SizedBox(width: AppSizes.width8),
                                Icon(
                                  Icons.access_time_filled,
                                  color: AppColor.primaryColor,
                                  size: AppSizes.radius16,
                                ),
                                SizedBox(width: AppSizes.width4),
                                Text(
                                  '25 mins',
                                  style: AppStyles.text14.copyWith(
                                    color: AppColor.blackColor,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: AppSizes.height8),
                            Text(
                              'Authentic sushi experience',
                              style: AppStyles.text14.copyWith(
                                color: AppColor.greyColor,
                              ),
                            ),
                            SizedBox(height: AppSizes.height12),
                            Wrap(
                              spacing: 8,
                              children: [
                                _buildTag('Japanese'),
                                _buildTag('Sushi'),
                                _buildTag('Sea food'),
                                _buildTag('Ramen'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSizes.height12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.padding12,
                    vertical: AppSizes.padding6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.whiteColor,
                    borderRadius: BorderRadius.circular(AppSizes.radius20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.greyColor.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 1,
                        offset: Offset(-1, 2),
                      ),
                    ],
                  ),
                  child: Text('Nigiri', style: AppStyles.text12),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.padding12,
                    vertical: AppSizes.padding6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.whiteColor,
                    borderRadius: BorderRadius.circular(AppSizes.radius20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.greyColor.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 1,
                        offset: Offset(-1, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    'Sashimi',
                    style: AppStyles.text12.copyWith(color: AppColor.greyColor),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.padding12,
                    vertical: AppSizes.padding6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.whiteColor,
                    borderRadius: BorderRadius.circular(AppSizes.radius20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.greyColor.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 1,
                        offset: Offset(-1, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    'Maki',
                    style: AppStyles.text12.copyWith(color: AppColor.greyColor),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.padding12,
                    vertical: AppSizes.padding6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.whiteColor,
                    borderRadius: BorderRadius.circular(AppSizes.radius20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.greyColor.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 1,
                        offset: Offset(-1, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    'Temaki',
                    style: AppStyles.text12.copyWith(color: AppColor.greyColor),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSizes.padding12,
                    vertical: AppSizes.padding6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.whiteColor,
                    borderRadius: BorderRadius.circular(AppSizes.radius20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.greyColor.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 1,
                        offset: Offset(-1, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    'Bento',
                    style: AppStyles.text12.copyWith(color: AppColor.greyColor),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSizes.height12),
            GridView.builder(
              padding: EdgeInsets.all(AppSizes.padding16),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppSizes.width10,
                mainAxisSpacing: AppSizes.height20,
                childAspectRatio: 0.95,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                return NigiriCard(
                  imagePath: items[index]['image']!,
                  title: items[index]['title']!,
                  price: items[index]['price']!,
                  onTap: isAdded[index],
                  onChanged: (bool newValue) {
                    setState(() {
                      isAdded[index] = newValue;
                      if (newValue) {
                        totalPrice += double.parse(items[index]['price']!.replaceAll("\$", ""));
                      } else {
                        totalPrice -= double.parse(items[index]['price']!.replaceAll("\$", ""));
                      }
                    });
                  },
                );
              },
            ),
            SizedBox(height: AppSizes.height35),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: AppSizes.height80,
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.padding20,
          vertical: AppSizes.padding12,
        ),
        decoration: BoxDecoration(
          color: AppColor.whiteColor,
          boxShadow: [
            BoxShadow(
              color: AppColor.greyColor.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 5,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Total Price', style: AppStyles.text14.copyWith(color: AppColor.greyColor)),
                Text(
                  '\$${totalPrice.toStringAsFixed(2)}',
                  style: AppStyles.text20.copyWith(color: AppColor.blackColor, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            SizedBox(
              width: AppSizes.width162,
              height: AppSizes.height40,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radius20)),
                ),
                child: Text('Go to orders', style: AppStyles.text16.copyWith(color: AppColor.whiteColor)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildTag(String label) {
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: AppSizes.padding6,
      vertical: AppSizes.padding6,
    ),
    decoration: BoxDecoration(
      color: AppColor.greyLightColor,
      borderRadius: BorderRadius.circular(AppSizes.radius20),
    ),
    child: Text(
      label,
      style: AppStyles.text12.copyWith(color: AppColor.greyColor),
    ),
  );
}
