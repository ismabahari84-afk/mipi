import 'package:flutter/material.dart';

class FiturBelajarItem {
  final String label;
  final String iconPath;
  final Color bgColor;
  final bool isNew;
  final String route;

  const FiturBelajarItem({
    required this.label,
    required this.iconPath,
    required this.bgColor,
    this.isNew = false,
    required this.route,
  });
}

class MateriItem {
  final String label;
  final String iconPath;
  final Color bgColor;
  final String route;

  const MateriItem({
    required this.label,
    required this.iconPath,
    required this.bgColor,
    required this.route,
  });
}

class UtilityItem {
  final String label;
  final String iconPath;
  final Color bgColor;
  final String route;

  const UtilityItem({
    required this.label,
    required this.iconPath,
    required this.bgColor,
    required this.route,
  });
}

class SectionCardItem {
  final String title;
  final String subtitle;
  final String iconPath;
  final Color bgColor;
  final String route;

  const SectionCardItem({
    required this.title,
    required this.subtitle,
    required this.iconPath,
    required this.bgColor,
    required this.route,
  });
}
