import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oroshi/core.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(
                AppIcons.pin,
                width: AppSizes.width50,
                height: AppSizes.height50,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Deliver now',
                      style: AppStyles.text12.copyWith(
                        color: AppColor.greyColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: [
                        Text('123 Tokyo Lane', style: AppStyles.text16),
                        Icon(
                          Icons.keyboard_arrow_down_outlined,
                          color: AppColor.greyColor,
                          size: AppSizes.radius24,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(width: AppSizes.width60),
            IconButton(
              onPressed: () {},
              icon: SizedBox(
                child: SvgPicture.asset(
                  AppIcons.notification,
                  width: AppSizes.width50,
                  height: AppSizes.height50,
                ),
              ),
            ),
          ],
        ),

      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(AppSizes.padding16),
              child: Container(
                width: AppSizes.width335,
                height: AppSizes.height44,
                decoration: BoxDecoration(
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    suffixIcon: Icon(Icons.mic, color: AppColor.greyColor),
                    hintText: 'Search sushi, rolls, sashimi...',
                    hintStyle: AppStyles.text14.copyWith(
                      color: AppColor.greyColor,
                      fontWeight: FontWeight.w500,
                    ),
                    prefixIcon: Icon(Icons.search, color: Color(0xFF1C1C1E)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSizes.radius99),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: AppSizes.height5),
            CustomCard(),
            SizedBox(height: AppSizes.height5),
            ListTile(
              leading: Text("Explore Sushi", style: AppStyles.text16),
              trailing: Text(
                "See All",
                style: AppStyles.text16.copyWith(color: AppColor.primaryColor),
              ),
            ),
            GridView.builder(
              padding: EdgeInsets.all(AppSizes.padding16),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppSizes.width12,
                mainAxisSpacing: AppSizes.height12,
                childAspectRatio: 0.95,
              ),
              itemCount: 4,
              itemBuilder: (context, index) {
                final items = [
                  {
                    'image': AppAssets.sakuraSushi,
                    'title': 'Sakura Sushi',
                    'rating': 4.8,
                    'minutes': 25,
                  },
                  {
                    'image': AppAssets.tokyoDelights,
                    'title': 'Tokyo Delights',
                    'rating': 4.5,
                    'minutes': 30,
                  },
                  {
                    'image': AppAssets.sushiWorld,
                    'title': 'Sushi World',
                    'rating': 4.5,
                    'minutes': 32,
                  },
                  {
                    'image': AppAssets.sushiExpress,
                    'title': 'Sushi Express',
                    'rating': 4.2,
                    'minutes': 34,
                  },
                ];

                return FoodCard(
                  imagePath: items[index]['image'] as String,
                  title: items[index]['title'] as String,
                  rating: items[index]['rating'] as double,
                  minutes: items[index]['minutes'] as int,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
