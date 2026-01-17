import 'package:flutter/material.dart';

import '../../theme/app_typography.dart';

class AppText extends StatelessWidget {
  final String text;
  final TextStyle? style;

  final TextAlign? textAlign;
  final int? maxLines;

  final TextOverflow? overflow;

  const AppText(
      this.text, {
        super.key,
        this.style,
        this.textAlign,
        this.maxLines,
        this.overflow,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: style ?? AppTypography.instance.bodyLarge,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
