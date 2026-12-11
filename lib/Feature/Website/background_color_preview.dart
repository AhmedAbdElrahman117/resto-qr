import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/custom_container.dart';
import 'package:resto_qr/Core/Widgets/loading_scaffold.dart';
import 'package:resto_qr/Feature/Website/View%20Model/website_cubit.dart';
import 'package:resto_qr/Feature/Website/View%20Model/website_state.dart';
import 'package:resto_qr/Feature/Website/Widgets/color_palette_widget.dart';
import 'package:resto_qr/Feature/Website/Widgets/preview_app_bar.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BackgroundColorPreview extends StatefulWidget {
  const BackgroundColorPreview({super.key});

  @override
  State<BackgroundColorPreview> createState() => _BackgroundColorPreviewState();
}

class _BackgroundColorPreviewState extends State<BackgroundColorPreview> {
  late final ValueNotifier<Color> _currentColor;

  @override
  void initState() {
    _currentColor = ValueNotifier(
      context.read<WebsiteCubit>().currentTheme.backgroundColor,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return LoadingScaffold<WebsiteCubit, WebsiteState>(
      appBar: PreviewAppBar(
        title: l10n.backgroundColorPreview,
        onPressed: () {
          context.read<WebsiteCubit>().update(
            backgroundColor: _currentColor.value,
          );
        },
      ),
      body: ResponsiveConstrainedBody(
        maxWidth: 680,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: .symmetric(
            vertical: Responsive.spacing(context, 24),
            horizontal: Responsive.horizontalPaddingOf(context),
          ),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(l10n.preview, style: AppText().semiBold16(context)),

              const SizedBox(height: 4),

              Text(
                l10n.backgroundColorPreviewDescription,
                style: AppText().caption(context),
              ),

              SizedBox(height: Responsive.spacing(context, 12)),

              ValueListenableBuilder(
                valueListenable: _currentColor,
                builder: (context, color, _) {
                  return previewBox(color, context);
                },
              ),

              SizedBox(height: Responsive.spacing(context, 28)),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.pickAColor,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: AppText().semiBold16(context),
                    ),
                  ),

                  ValueListenableBuilder(
                    valueListenable: _currentColor,
                    builder: (context, color, _) {
                      return colorCirclePreview(color, context);
                    },
                  ),
                ],
              ),

              const SizedBox(height: 4),

              Text(
                l10n.chooseBackgroundColor,
                style: AppText().caption(context),
              ),

              SizedBox(height: Responsive.spacing(context, 12)),

              ColorPaletteWidget(primaryColor: _currentColor),
            ],
          ),
        ),
      ),
    );
  }

  CustomContainer previewBox(Color color, BuildContext context) {
    return CustomContainer(
      color: color,
      padding: .all(Responsive.w(context, 20, min: 14, max: 24)),
      width: .infinity,
      child: Skeletonizer(
        enabled: true,
        child: Column(
          mainAxisSize: .min,
          spacing: Responsive.spacing(context, 10),
          crossAxisAlignment: .start,
          mainAxisAlignment: .spaceEvenly,
          children: List.generate(
            4,
            (index) => Text(
              AppLocalization.of(context).previewBackgroundColor,
              style: AppText().bold20(context),
            ),
          ),
        ),
      ),
    );
  }

  Container colorCirclePreview(Color color, BuildContext context) {
    final size = Responsive.w(context, 24, min: 20, max: 28);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: .circle,
        border: .all(
          color: AppConstants().neonBlue.withValues(alpha: 0.4),
          width: 2,
        ),
      ),
    );
  }
}
