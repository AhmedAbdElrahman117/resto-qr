import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
    final radius = Responsive.radius(context, 12);

    return ListTile(
      onTap: () {
        var bloc = context.read<WebsiteCubit>();
        Navigation().push(
          context,
          BlocProvider.value(value: bloc, child: component.preview),
        );
      },
      tileColor: AppTheme().fillColor(context),
      contentPadding: .symmetric(
        vertical: Responsive.w(context, 8, min: 6, max: 12),
        horizontal: Responsive.w(context, 14, min: 10, max: 18),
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
          padding: .all(Responsive.w(context, 11, min: 8, max: 14)),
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
        Icons.arrow_forward_ios_rounded,
        color: AppConstants().neonBlue,
        size: Responsive.icon(context, 18, min: 15, max: 22),
      ),
    );
  }
}
