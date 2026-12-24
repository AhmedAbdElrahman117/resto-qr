import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Entitlement/entitlement_cubit.dart';
import 'package:resto_qr/Core/Models/user_model.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/assets.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Feature/Subscription/Widgets/plan_badge.dart';

class ProfileInfo extends StatelessWidget {
  const ProfileInfo({super.key, required this.info});

  final UserModel info;

  @override
  Widget build(BuildContext context) {
    final avatarRadius = Responsive.w(context, 28, min: 22, max: 34);
    return CustomContainer(
      child: ListTile(
        contentPadding: Responsive.listTilePadding(context),
        leading: CircleAvatar(
          backgroundImage: info.restaurantLogoURL != null
              ? CachedNetworkImageProvider(
                  info.restaurantLogoURL!,
                )
              : const AssetImage(Assets.imagesNoImageAvailable),
          maxRadius: avatarRadius,
          backgroundColor: AppConstants().neonBlue,
        ),
        title: Text(
          info.userName,
          maxLines: 1,
          overflow: .ellipsis,
          style: AppText().bold18(context),
        ),
        trailing: BlocBuilder<EntitlementCubit, EntitlementState>(
          builder: (context, entState) => PlanBadge(
            entitlement: entState.entitlement,
            compact: true,
          ),
        ),
        subtitle: Text(
          info.restaurantName,
          maxLines: 1,
          overflow: .ellipsis,
          style: AppText()
              .caption(context)
              .copyWith(color: AppConstants().neonBlue),
        ),
      ),
    );
  }
}
