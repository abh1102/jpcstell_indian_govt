import 'package:flutter/material.dart';

class ProfileMenuItemModel {
  final IconData icon;
  final String title;
  final bool isLogout;

  const ProfileMenuItemModel({
    required this.icon,
    required this.title,
    this.isLogout = false,
  });
}
