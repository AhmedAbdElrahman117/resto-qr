import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_cubit.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Utils/toast.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Core/Widgets/sliver_sized_box.dart';
import 'package:resto_qr/Feature/Subscription/View%20Model/subscription_cubit.dart';
import 'package:resto_qr/Feature/Subscription/View%20Model/subscription_state.dart';
import 'package:resto_qr/Feature/Subscription/Widgets/current_plan_card.dart';
import 'package:resto_qr/Feature/Subscription/Widgets/plan_card.dart';

class SubscriptionsView extends StatefulWidget {
  const SubscriptionsView({super.key});

  @override
  State<SubscriptionsView> createState() => _SubscriptionsViewState();
}

class _SubscriptionsViewState extends State<SubscriptionsView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<EntitlementCubit>().refresh();
      context.read<SubscriptionCubit>().loadPlans();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final theme = AppTheme();
    final constants = AppConstants();
    final hPad = Responsive.horizontalPaddingOf(context);

    return Scaffold(
      body: BlocListener<SubscriptionCubit, SubscriptionState>(
        listener: (context, state) {
          if (state is SubscriptionPurchaseSuccess) {
            Toast().showSuccess(
              title: l10n.subscriptionActivatedTitle,
              description: l10n.subscriptionActivatedDescription,
            );
          } else if (state is SubscriptionPaymentPending) {
            Toast().showSuccess(
              title: l10n.paymentPendingTitle,
              description: l10n.paymentPendingDescription,
            );
          } else if (state is SubscriptionRestoreCompleted) {
            if (state.restoredAny) {
              Toast().showSuccess(
                title: l10n.restorePurchases,
                description: l10n.restorePurchasesSuccess,
              );
            } else {
              Toast().showError(
                title: l10n.restorePurchases,
                description: l10n.restorePurchasesEmpty,
              );
            }
          } else if (state is SubscriptionError) {
            Toast().showError(
              title: l10n.billingError,
              description: state.message,
            );
          }
        },
        child: ResponsiveConstrainedBody(
          maxWidth: Responsive.contentMaxWidth,
          child: RefreshIndicator(
            color: constants.neonBlue,
            onRefresh: () async {
              await context.read<EntitlementCubit>().refresh();
              if (context.mounted) {
                await context.read<SubscriptionCubit>().loadPlans();
              }
            },
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              slivers: [
                SliverAppBar(
                  title: Text(l10n.subscriptions),
                  centerTitle: true,
                  floating: true,
                  snap: true,
                ),
                SliverPadding(
                  padding: .symmetric(horizontal: hPad),
                  sliver: BlocBuilder<EntitlementCubit, EntitlementState>(
                    builder: (context, entState) {
                      final ent = entState.entitlement;
                      final isPlanSwitch =
                          ent.isSubscribed && ent.source == 'google_play';

                      return SliverMainAxisGroup(
                        slivers: [
                          SliverSizedBox(height: Responsive.gapMd(context)),

                          SliverToBoxAdapter(
                            child: CurrentPlanCard(entitlement: ent),
                          ),

                          SliverSizedBox(height: Responsive.sectionGap(context)),

                          SliverToBoxAdapter(
                            child: Column(
                              crossAxisAlignment: .start,
                              spacing: Responsive.gapXs(context),
                              children: [
                                Text(
                                  l10n.availablePlans,
                                  style: AppText().bold18(context),
                                ),
                                Text(
                                  l10n.choosePlanDescription,
                                  style: AppText().caption(context),
                                ),
                              ],
                            ),
                          ),

                          SliverSizedBox(height: Responsive.gapMd(context)),

                          BlocBuilder<SubscriptionCubit, SubscriptionState>(
                            builder: (context, subState) {
                              if (subState is SubscriptionLoadingPlans &&
                                  subState.plans.isEmpty) {
                                return SliverToBoxAdapter(
                                  child: Padding(
                                    padding: .symmetric(
                                      vertical: Responsive.sectionGap(context),
                                    ),
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        color: constants.neonBlue,
                                      ),
                                    ),
                                  ),
                                );
                              }

                              if (subState.plans.isEmpty) {
                                return SliverToBoxAdapter(
                                  child: CustomContainer(
                                    padding: Responsive.cardPadding(context),
                                    child: Row(
                                      spacing: Responsive.gapMd(context),
                                      children: [
                                        Icon(
                                          Icons.info_outline_rounded,
                                          color: theme.secondaryText(context),
                                          size: Responsive.iconMd(context),
                                        ),
                                        Expanded(
                                          child: Text(
                                            l10n.noPlansAvailable,
                                            style: AppText().regular14(
                                              context,
                                              theme.secondaryText(context),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }

                              final isAnyPurchasing =
                                  subState is SubscriptionPurchasing;
                              final activeCode =
                                  subState is SubscriptionPurchasing
                                  ? subState.activePlanCode
                                  : null;

                              return SliverList.separated(
                                itemCount: subState.plans.length,
                                separatorBuilder: (_, _) => SizedBox(
                                  height: Responsive.gapMd(context),
                                ),
                                itemBuilder: (context, index) {
                                  final offer = subState.plans[index];
                                  return PlanCard(
                                    offer: offer,
                                    isPurchasing:
                                        isAnyPurchasing &&
                                        activeCode == offer.plan.code,
                                    isAnyPurchasing: isAnyPurchasing,
                                    isPlanSwitch: isPlanSwitch,
                                    onSelect: () => context
                                        .read<SubscriptionCubit>()
                                        .subscribe(offer),
                                  );
                                },
                              );
                            },
                          ),

                          SliverSizedBox(height: Responsive.sectionGap(context)),

                          SliverToBoxAdapter(
                            child: Column(
                              spacing: Responsive.gapSm(context),
                              children: [
                                if (ent.hasPlaySubscriptionHistory)
                                  SizedBox(
                                    width: .infinity,
                                    child: OutlinedButton.icon(
                                      onPressed: () => context
                                          .read<SubscriptionCubit>()
                                          .openManageInGooglePlay(),
                                      icon: Icon(
                                        Icons.open_in_new_rounded,
                                        size: Responsive.iconSm(context),
                                      ),
                                      label: Text(
                                        l10n.manageInGooglePlay,
                                        style: AppText().semiBold14(
                                          context,
                                          constants.neonBlue,
                                        ),
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: constants.neonBlue,
                                        side: BorderSide(
                                          color: constants.neonBlue.withValues(
                                            alpha: 0.5,
                                          ),
                                          width: 1.4,
                                        ),
                                        padding: const .symmetric(
                                          horizontal: 16,
                                          vertical: 12,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: .circular(
                                            Responsive.tileRadius(context),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                SizedBox(
                                  width: .infinity,
                                  child: TextButton.icon(
                                    onPressed: () => context
                                        .read<SubscriptionCubit>()
                                        .restorePurchases(),
                                    icon: Icon(
                                      Icons.restore_rounded,
                                      size: Responsive.iconSm(context),
                                      color: theme.secondaryText(context),
                                    ),
                                    label: Text(
                                      l10n.restorePurchases,
                                      style: AppText().semiBold14(
                                        context,
                                        theme.secondaryText(context),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SliverSizedBox(
                            height: Responsive.pageBottomGap(context),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
