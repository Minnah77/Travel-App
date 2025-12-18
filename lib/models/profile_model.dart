import 'package:flutter/material.dart';

class ProfileModel {
  ProfileModel(
      {required this.icon, required this.value, required this.onEditTap});
  final IconData icon;
  final String value;
  final VoidCallback onEditTap;
}
