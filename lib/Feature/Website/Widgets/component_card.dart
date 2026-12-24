import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Entitlement/feature_gate.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/navigation.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/universal_image.dart';
import 'package:resto_qr/Feature/Website/Models/component_model.dart';
import 'package:resto_qr/Feature/Website/View%20Model/website_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ComponentCard extends StatelessWidget {
  const ComponentCard({
    super.key,
    required this.component,
  });

  final ComponentModel component;

  @override
  Widget build(BuildContext context) {
    final iconBox = Responsive.w(context, 56, min: 44, max: 64);
    final radius = Responsive.tileRadius(context);
    final requiredFeature = component.requiredFeature;
    final isLocked =
        requiredFeature != null && !context.watchCanUseFeature(requiredFeature);

    return ListTile(
      onTap: () {
        if (requiredFeature != null && !context.guardFeature(requiredFeature)) {
          return;
        }
        var bloc = context.read<WebsiteCubit>();
        Navigation().push(
          context,
          BlocProvider.value(value: bloc, child: component.preview),
        );
      },
      tileColor: AppTheme().fillColor(context),
      contentPadding: Responsive.listTilePadding(
        context,
        horizontal: 12,
        vertical: 0,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: .circular(radius),
        side: BorderSide(
          color: AppTheme().borderColor(context),
          width: 2,
        ),
      ),
      leading: Skeleton.leaf(
        child: Container(
          width: iconBox,
          height: iconBox,
          padding: Responsive.iconBoxPadding(context),
          decoration: BoxDecoration(
            color: AppConstants().neonBlue.withValues(alpha: 0.15),
            borderRadius: .circular(radius),
          ),
          child: UniversalImage(
            source: component.image,
            color: component.color,
          ),
        ),
      ),
      title: Text(
        component.name,
        style: AppText().semiBold16(context),
      ),
      subtitle: Text(
        component.description,
        style: AppText().caption(context),
      ),
      trailing: Icon(
        isLocked ? Icons.lock_rounded : Icons.arrow_forward_ios_rounded,
        color: AppConstants().neonBlue,
        size: isLocked
            ? Responsive.iconMd(context)
            : Responsive.trailingIcon(context),
      ),
    );
  }
}
