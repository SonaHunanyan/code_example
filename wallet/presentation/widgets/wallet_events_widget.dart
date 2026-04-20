import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:famville_app/common/consts/app_consts.dart';
import 'package:famville_app/common/consts/app_image.dart';
import 'package:famville_app/common/consts/app_routes.dart';
import 'package:famville_app/common/extensions/date_time_extensions.dart';
import 'package:famville_app/common/extensions/time_slot_extension.dart';
import 'package:famville_app/common/helper/route/route_manager.dart';
import 'package:famville_app/common/theme/app_colors.dart';
import 'package:famville_app/common/theme/text_styles.dart';
import 'package:famville_app/core/domain/entities/activity.dart';
import 'package:famville_app/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:famville_app/gen/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class WalletEventsWidget extends StatefulWidget {
  const WalletEventsWidget({
    required this.activities,
    super.key,
  });
  final List<Activity> activities;

  @override
  State<WalletEventsWidget> createState() => _WalletEventsWidgetState();
}

class _WalletEventsWidgetState extends State<WalletEventsWidget> {
  final ScrollController _scrollController = ScrollController();

  void handlePagination() {
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    if (_scrollController.offset == _scrollController.position.maxScrollExtent) {
      context.read<WalletCubit>().getMyCreatedInternalEvents();
    }
  }

  @override
  void initState() {
    super.initState();
    handlePagination();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.t.your_events,
            style: TextStyles.bold(fontSize: 20, color: AppColors.greyShades.shade900),
          ),
          const SizedBox(height: 16),
          Expanded(
              child: ListView.builder(
            controller: _scrollController,
            itemCount: widget.activities.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _ActivityCard(
                    activity: widget.activities[index], isLast: widget.activities[index] == widget.activities.last),
              );
            },
          ))
        ],
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({required this.activity, required this.isLast});
  final Activity activity;
  final bool isLast;
  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final t = activity.sessions?.firstOrNull?.time;
    final start = t?.start;
    final end = t?.end;
    final startTime = start != null ? DateTime.parse(start).tohhmma(locale: locale) : '';
    final endTime = end != null ? DateTime.parse(end).tohhmma(locale: locale) : '';
    return GestureDetector(
      onTap: () async {
        AppRouteManager.pushNamed(AppRoutes.eventDetails, arguments: {
          AppConst.eventId: activity.uuid,
          AppConst.isModificationAllowed: true,
        });
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 104,
            width: 100,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CachedNetworkImage(
                imageUrl: activity.imageUrls?.first ?? '',
                errorWidget: (context, url, error) => Image.asset(
                  AppImage.activityPlaceholder.pathPNG(),
                  fit: BoxFit.cover,
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  activity.name ?? '',
                  style: TextStyles.bold(fontSize: 16, color: AppColors.eerieBlack),
                ),
                const SizedBox(height: 4),
                if (activity.sessions != null && activity.sessions?.isNotEmpty == true)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: SizedBox(
                          height: 20,
                          width: 20,
                          child: SvgPicture.asset(
                            AppImage.icCalendarClockTwo.path(),
                            colorFilter: ColorFilter.mode(AppColors.secondaryText, BlendMode.srcIn),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AutoSizeText(
                            t?.formattedDate(context) ?? '',
                            style: TextStyles.medium(fontSize: 14, color: AppColors.secondaryText),
                            maxLines: 1,
                          ),
                          AutoSizeText(
                            '$startTime - $endTime',
                            style: TextStyles.medium(fontSize: 14, color: AppColors.secondaryText),
                            maxLines: 1,
                          ),
                        ],
                      ),
                    ],
                  ),
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: _ScanButton(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScanButton extends StatelessWidget {
  const _ScanButton();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await AppRouteManager.pushNamed(AppRoutes.scanQRTicket);
      },
      child: IntrinsicWidth(
        child: Container(
          padding: const EdgeInsets.only(left: 12, right: 16, top: 9, bottom: 9),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.iconsSecondary,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 20,
                height: 20,
                child: SvgPicture.asset(
                  AppImage.scan.path(),
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 8),
              Text(context.t.scan_tickets, style: TextStyles.bold(fontSize: 14, color: AppColors.primary)),
            ],
          ),
        ),
      ),
    );
  }
}
