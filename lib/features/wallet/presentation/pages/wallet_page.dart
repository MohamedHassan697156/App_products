import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nagaa/shared/presentation/widgets/custom_app_bar.dart';
import '../../../../core/theme/app_colors.dart';

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Note: In a real app, use the user's package name 'nagaa' instead of 'products'
    return Scaffold(
      backgroundColor: AppColors.colorWhite,
      appBar: CustomAppBar(
        titleKey: "Wallet".tr(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              _buildMainBalanceCard(),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: _buildSecondaryCard(
                      icon: Icons.sell_outlined,
                      title: "Discount Balance".tr(),
                      subtitle: "Get discounts from your favorite restaurants".tr(),
                      amount: "35.00",
                      currency: "USD".tr(),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _buildSecondaryCard(
                      icon: Icons.credit_card_outlined,
                      title: "Refund Balance".tr(),
                      subtitle: "Refunded amount from any online payment method".tr(),
                      amount: "35.00",
                      currency: "USD".tr(),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              Text(
                "Wallet Transactions".tr(),
                style: GoogleFonts.montserrat(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkText,
                ),
              ),
              SizedBox(height: 16.h),
              _buildTransactionList(),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainBalanceCard() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.colorWhite,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Wallet Balance".tr(),
                  style: GoogleFonts.montserrat(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.grey,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  "1850 ${'Points'.tr()}",
                  style: GoogleFonts.montserrat(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1B5E20),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(15.r),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Icon(
              Icons.account_balance_wallet,
              color: const Color(0xFF8D6E63),
              size: 45.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecondaryCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String amount,
    required String currency,
  }) {
    return Container(
      padding: EdgeInsets.all(12.w),
      height: 200.h,
      decoration: BoxDecoration(
        color: AppColors.colorWhite,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: const BoxDecoration(
              color: Color(0xFFFFF3E0),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFFE65100), size: 28.sp),
          ),
          SizedBox(height: 8.h),
          Flexible(
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.montserrat(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.darkText,
              ),
            ),
          ),
          SizedBox(height: 4.h),
          Flexible(
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.montserrat(
                fontSize: 10.sp,
                color: AppColors.grey,
                height: 1.2,
              ),
            ),
          ),
          const Spacer(),
          Text(
            "$amount $currency",
            style: GoogleFonts.montserrat(
              fontSize: 17.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.masterColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 3,
      separatorBuilder: (context, index) => SizedBox(height: 16.h),
      itemBuilder: (context, index) {
        return _buildTransactionItem();
      },
    );
  }

  Widget _buildTransactionItem() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.colorWhite,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "28.00",
            style: GoogleFonts.montserrat(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.masterColor,
            ),
          ),
          const Spacer(),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        "date_time_placeholder".tr(),
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.montserrat(
                          fontSize: 13.sp,
                          color: AppColors.darkText,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 16.sp,
                      color: AppColors.masterColor,
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Text(
                  "order_id_placeholder".tr(),
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.montserrat(
                    fontSize: 12.sp,
                    color: AppColors.grey,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  "restaurant_name_placeholder".tr(),
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.montserrat(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.darkText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
