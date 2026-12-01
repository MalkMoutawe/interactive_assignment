
import 'package:flutter/material.dart';
import 'm_colors.dart';

class MText {
  static const TextStyle heading = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: MColors.text,
  );

  static const TextStyle subHeading = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: MColors.primary,
  );

  static const TextStyle body = TextStyle(
    fontSize: 16,
    color: MColors.text,
    height: 1.6,
  );

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: MColors.white,
  );
}
