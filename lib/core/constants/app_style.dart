import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'color_constants.dart';

class AppStyles {
  static final text10 = GoogleFonts.inter(fontSize: 10.sp);
 static final TextStyle text12 =GoogleFonts.inter(fontSize: 12.sp);
 static final TextStyle text14 = GoogleFonts.inter(
    fontSize: 14.sp,
    color: AppColor.greyColor,
  );
 static  final TextStyle text16 = GoogleFonts.inter(
   color: AppColor.blackColor,
    fontWeight: FontWeight.w600,
    fontSize: 16.sp,
  );
 static  final TextStyle text20 = GoogleFonts.inter(
    color: AppColor.blackColor,
    fontWeight: FontWeight.w600,
    fontSize: 20.sp,
  );
}
