import 'package:famville_app/common/consts/app_image.dart';
import 'package:famville_app/common/extensions/double_extension.dart';
import 'package:famville_app/common/theme/app_colors.dart';
import 'package:famville_app/common/theme/text_styles.dart';
import 'package:famville_app/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:famville_app/features/wallet/presentation/cubit/wallet_state.dart';
import 'package:famville_app/gen/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WalletBalanceWidget extends StatelessWidget {
  const WalletBalanceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WalletCubit, WalletState>(
      builder: (context, state) => Container(
        width: double.infinity,
        height: 88,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: AppColors.secondary,
          image: DecorationImage(
            image: AssetImage(AppImage.walletBalanceBackground.pathPNG()),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.t.total_money_earned_on_famville,
              style: TextStyles.bold(fontSize: 14, color: AppColors.white),
            ),
            const SizedBox(height: 7),
            Text(
              (state.walletAccount?.balance?.available ?? 0).formatPrice(),
              style: TextStyles.bold(fontSize: 24, color: AppColors.white),
            ),
          ],
        ),
      ),
    );
  }
}
