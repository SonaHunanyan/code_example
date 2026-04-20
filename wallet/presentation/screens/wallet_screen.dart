import 'package:famville_app/common/consts/app_consts.dart';
import 'package:famville_app/common/theme/app_colors.dart';
import 'package:famville_app/common/theme/text_styles.dart';
import 'package:famville_app/common/util/app_url_launcher.dart';
import 'package:famville_app/common/widget/app_bar.dart';
import 'package:famville_app/common/widget/divider/primary_divider.dart';
import 'package:famville_app/common/widget/loader/primary_loader.dart';
import 'package:famville_app/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:famville_app/features/wallet/presentation/cubit/wallet_state.dart';
import 'package:famville_app/features/wallet/presentation/widgets/wallet_balance_widget.dart';
import 'package:famville_app/features/wallet/presentation/widgets/wallet_empty_events_placeholder.dart';
import 'package:famville_app/features/wallet/presentation/widgets/wallet_events_widget.dart';
import 'package:famville_app/gen/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      context.read<WalletCubit>().getWalletAccount();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WalletCubit, WalletState>(builder: (context, state) {
      final type = getType(state);
      return Scaffold(
        appBar: GlobalAppBar(
          context,
          titleText: context.t.creator_wallet,
          // actions: [
          //   IconButton(
          //     onPressed: () {},
          //     icon: Icon(Icons.add, color: AppColors.secondaryText),
          //   ),
          // ],
        ),
        body: SafeArea(
          child: Center(
            child: Column(
              children: [
                const PrimaryDivider(heihgt: 1),
                //  const WalletWarningWidget(status: WalletStatus.missingContent),
                const SizedBox(height: 16),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        const WalletBalanceWidget(),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${context.t.powered_by} ',
                              style: TextStyles.medium(fontSize: 12, color: AppColors.secondaryText),
                            ),
                            GestureDetector(
                              onTap: () {
                                AppUrlLauncher.launchExternalUrlString(AppConst.stripeUrl);
                              },
                              child: Text(
                                context.t.stripe,
                                style: TextStyles.medium(
                                  fontSize: 12,
                                  color: AppColors.secondaryText,
                                  textDecoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          context.t.your_payout_may_take_a_few_days_to_show,
                          style: TextStyles.regular(fontSize: 12, color: AppColors.black),
                        ),
                        if (state is WalletStateInitial)
                          const Expanded(child: PrimaryLoader())
                        else if (type != null && state.myCreatedInternalEvents.isEmpty)
                          Expanded(
                            child: WalletEmptyEventsPlaceholder(type: type),
                          )
                        else
                          Expanded(
                            child: WalletEventsWidget(activities: state.myCreatedInternalEvents),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  WalletEmptyEventsPlaceholderType? getType(WalletState state) {
    if (state.walletAccount?.detailsSubmitted != true) {
      return WalletEmptyEventsPlaceholderType.stripeNotConnected;
    }
    if (state.myCreatedInternalEvents.isEmpty) {
      return WalletEmptyEventsPlaceholderType.noPaidEventsYet;
    }
    return null;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
