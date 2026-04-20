import 'package:famville_app/common/consts/app_image.dart';
import 'package:famville_app/common/theme/app_colors.dart';
import 'package:famville_app/common/theme/text_styles.dart';
import 'package:famville_app/common/widget/app_button.dart';
import 'package:famville_app/features/wallet/domain/model/wallet_status/wallet_status.dart';
import 'package:famville_app/gen/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WalletWarningWidget extends StatelessWidget {
  const WalletWarningWidget({super.key, required this.status});
  final WalletStatus status;

  @override
  Widget build(BuildContext context) {
    if (status == WalletStatus.verified) {
      return const SizedBox();
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
      ),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                height: 24,
                width: 24,
                child: SvgPicture.asset(
                  status.icon().path(),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  status.title(context),
                  style: TextStyles.medium(fontSize: 14, color: AppColors.primary),
                ),
              )
            ],
          ),
          if (status == WalletStatus.missingContent)
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: _ReviewButton(),
            ),
        ],
      ),
    );
  }
}

extension on WalletStatus {
  String title(BuildContext context) {
    return switch (this) {
      WalletStatus.pendingVerification => context.t.pending_verification_reviewing_documents,
      WalletStatus.missingContent => context.t.action_required_upload_missing_content,
      WalletStatus.verified => '',
    };
  }

  String icon() => switch (this) {
        WalletStatus.pendingVerification => AppImage.pendingVerification,
        WalletStatus.missingContent => AppImage.actionRequired,
        WalletStatus.verified => '',
      };
}

class _ReviewButton extends StatelessWidget {
  const _ReviewButton();

  @override
  Widget build(BuildContext context) {
    return AppButton(
      labelText: context.t.review,
      color: AppColors.primary,
      borderRadius: 100,
      buttonHeight: 36,
      labelStyle: TextStyles.bold(color: AppColors.white, fontSize: 14),
      onTap: () {},
    );
  }
}
