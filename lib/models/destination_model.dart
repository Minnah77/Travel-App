import 'package:flutter/material.dart';

class DestinationModel {
  const DestinationModel(
      {required this.cityName,
      required this.recomndedHotels,
      required this.costPerDays,
      required this.image,
      this.color = const Color(0xffe3e6d0),
      this.isFavorite = false,
      this.onHeartTapped});
  final bool isFavorite;
  final VoidCallback? onHeartTapped;
  final String image;
  final String cityName;
  final String recomndedHotels;
  final String costPerDays;
  final Color color;
}
