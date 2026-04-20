import 'package:famville_app/common/theme/app_colors.dart';
import 'package:famville_app/common/theme/text_styles.dart';
import 'package:famville_app/common/widget/app_button.dart';
import 'package:famville_app/features/my_events/presentation/widgets/event_private_type_sheet.dart';
import 'package:famville_app/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:famville_app/features/wallet/presentation/cubit/wallet_state.dart';
import 'package:famville_app/gen/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum WalletEmptyEventsPlaceholderType {
  stripeNotConnected,
  noPaidEventsYet,
}

class WalletEmptyEventsPlaceholder extends StatelessWidget {
  const WalletEmptyEventsPlaceholder({
    super.key,
    required this.type,
  });

  final WalletEmptyEventsPlaceholderType type;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WalletCubit, WalletState>(
      builder: (context, state) {
        final title = type.title(context);
        final subtitle = type.subtitle(context);
        final buttonText = type.buttonText(context);
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyles.bold(fontSize: 32, color: AppColors.greyShades.shade900),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              subtitle,
              style: TextStyles.medium(fontSize: 16, color: AppColors.secondaryText),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            AppButton(
              isLoading: state is WalletStateLoading,
              labelText: buttonText,
              color: AppColors.primary,
              labelStyle: TextStyles.bold(fontSize: 16, color: AppColors.white),
              onTap: () {
                switch (type) {
                  case WalletEmptyEventsPlaceholderType.stripeNotConnected:
                    context.read<WalletCubit>().connect();
                    break;
                  case WalletEmptyEventsPlaceholderType.noPaidEventsYet:
                    EventPrivateTypeModal.show(context);
                }
              },
            ),
            const SizedBox(height: 50),
          ],
        );
      },
    );
  }
}

extension on WalletEmptyEventsPlaceholderType {
  String title(BuildContext context) {
    switch (this) {
      case WalletEmptyEventsPlaceholderType.stripeNotConnected:
        return context.t.earn_money_by_monetizing_your_activities_in_famville;
      case WalletEmptyEventsPlaceholderType.noPaidEventsYet:
        return context.t.no_paid_events_yet;
    }
  }

  String subtitle(BuildContext context) {
    switch (this) {
      case WalletEmptyEventsPlaceholderType.stripeNotConnected:
        return context.t.create_events_and_earn_money_by_connecting_your_stripe_account;
      case WalletEmptyEventsPlaceholderType.noPaidEventsYet:
        return context.t.create_events_and_earn_money_by_adding_a_ticketed_activity;
    }
  }

  String buttonText(BuildContext context) {
    switch (this) {
      case WalletEmptyEventsPlaceholderType.stripeNotConnected:
        return context.t.connect_to_stripe;
      case WalletEmptyEventsPlaceholderType.noPaidEventsYet:
        return context.t.create_your_first_paid_event;
    }
  }
}
