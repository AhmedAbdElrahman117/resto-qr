import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_cubit.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_model.dart';
import 'package:resto_qr/Core/Utils/app_dialogs.dart';
import 'package:resto_qr/Feature/Subscription/Dialogs/locked_feature_dialog.dart';

extension EntitlementContextX on BuildContext {
  EntitlementModel get entitlement => read<EntitlementCubit>().current;

  bool canUseFeature(AppFeature feature) =>
      read<EntitlementCubit>().canUse(feature);

  bool watchCanUseFeature(AppFeature feature) => select<EntitlementCubit, bool>(
    (cubit) => cubit.canUse(feature),
  );

  /// Returns `true` if unlocked; otherwise opens [LockedFeatureDialog] and returns `false`.
  bool guardFeature(AppFeature feature, {String? customLabel}) {
    final cubit = read<EntitlementCubit>();
    if (cubit.canUse(feature)) return true;

    AppDialogs().showDialog(
      context: this,
      child: LockedFeatureDialog(
        featureName: customLabel ?? feature.localizedName(this),
        isOfflineStale: cubit.state.isOfflineStale,
      ),
    );
    return false;
  }

  /// Returns `true` if under the plan limit (or unlimited); otherwise opens
  /// [LockedFeatureDialog] with the limit context and returns `false`.
  bool guardLimit(
    PlanLimitKey key, {
    required int currentCount,
    String? customLabel,
  }) {
    final cubit = read<EntitlementCubit>();
    if (cubit.state.isOfflineStale) {
      AppDialogs().showDialog(
        context: this,
        child: LockedFeatureDialog(
          featureName: customLabel ?? key.localizedName(this),
          isOfflineStale: true,
        ),
      );
      return false;
    }

    final maxAllowed = cubit.limitOf(key);
    if (maxAllowed == null || currentCount < maxAllowed) return true;

    AppDialogs().showDialog(
      context: this,
      child: LockedFeatureDialog(
        featureName: customLabel ?? key.localizedName(this),
        limitValue: maxAllowed,
      ),
    );
    return false;
  }
}

class FeatureGate extends StatelessWidget {
  const FeatureGate({
    super.key,
    required this.feature,
    required this.child,
    this.lockedBuilder,
  });

  final AppFeature feature;
  final Widget child;
  final Widget Function(BuildContext context, EntitlementModel entitlement)?
  lockedBuilder;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EntitlementCubit, EntitlementState>(
      builder: (context, state) {
        if (!state.isOfflineStale && state.entitlement.hasFeature(feature)) {
          return child;
        }
        if (lockedBuilder != null) {
          return lockedBuilder!(context, state.entitlement);
        }
        return child;
      },
    );
  }
}
