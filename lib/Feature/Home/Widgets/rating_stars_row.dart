import 'package:material_ui/material_ui.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';

class RatingStarsRow extends StatelessWidget {
  const RatingStarsRow({
    super.key,
    required this.rating,
    this.maxStars = 5,
    this.size = 18,
    this.spacing = 2,
  });

  final double rating;
  final int maxStars;
  final double size;
  final double spacing;

  static const Color _starGold = Color(0xFFF59E0B);

  @override
  Widget build(BuildContext context) {
    final emptyColor = AppTheme().borderColor(context);
    return Row(
      mainAxisSize: .min,
      children: List.generate(maxStars, (index) {
        final threshold = index + 1;
        final IconData icon;
        final Color color;
        if (rating >= threshold) {
          icon = Icons.star_rounded;
          color = _starGold;
        } else if (rating >= threshold - 0.5) {
          icon = Icons.star_half_rounded;
          color = _starGold;
        } else {
          icon = Icons.star_rounded;
          color = emptyColor;
        }
        return Padding(
          padding: EdgeInsetsDirectional.only(
            end: index == maxStars - 1 ? 0 : spacing,
          ),
          child: Icon(icon, size: size, color: color),
        );
      }),
    );
  }
}
