import 'package:flutter/material.dart';
import 'package:travel_app/models/destination_model.dart';
import 'dart:async';

class DestinationCard extends StatefulWidget {
  const DestinationCard(
      {super.key, required this.destinationModel, this.onHeartTapped});
  final DestinationModel destinationModel;
  final VoidCallback? onHeartTapped;

  @override
  State<DestinationCard> createState() => _DestinationCardState();
}

class _DestinationCardState extends State<DestinationCard> {
  bool isTappedForRemoval = false;
  Timer? removalTimer;
  static const int kRemovalDelaySeconds = 1;

  @override
  void dispose() {
    removalTimer?.cancel();
    super.dispose();
  }

  void handleHeartTap() {
    setState(() {
      isTappedForRemoval = true;
    });

    removalTimer = Timer(const Duration(seconds: kRemovalDelaySeconds), () {
      if (widget.onHeartTapped != null) {
        widget.onHeartTapped!();
      }
    });
  }

  void cancelRemoval() {
    removalTimer?.cancel();

    setState(() {
      isTappedForRemoval = false;
    });
  }

  void onHeartIconTapped() {
    if (isTappedForRemoval) {
      cancelRemoval();
    } else {
      handleHeartTap();
    }
  }

  @override
  Widget build(BuildContext context) {
    Color heartColor =
        isTappedForRemoval ? Color(0xff231212) : const Color(0xff231212);
    IconData heartIcon =
        isTappedForRemoval ? Icons.favorite_border : Icons.favorite;
    return Stack(children: [
      Transform.scale(
        scale: 0.97,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 500),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AspectRatio(
                  aspectRatio: 14 / 9,
                  child: Image.asset(
                    widget.destinationModel.image,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  color: widget.destinationModel.color,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.destinationModel.cityName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 30,
                              fontFamily: 'Satoshi',
                            ),
                      ),
                      const SizedBox(
                        height: 9,
                      ),
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.destinationModel.costPerDays,
                                style: TextStyle(
                                    color: Color(0xff231212), fontSize: 13),
                              ),
                              Text(
                                widget.destinationModel.recomndedHotels,
                                style: TextStyle(
                                    color: Color(0xff231212), fontSize: 13),
                              ),
                            ],
                          ),
                          Spacer(
                            flex: 1,
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xff231212),
                                fixedSize: Size(100, 50),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30))),
                            onPressed: () {},
                            child: const Text(
                              'Explore',
                              style: TextStyle(
                                  fontWeight: FontWeight.w300,
                                  color: Color(0xffe3e6d0),
                                  fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
      if (widget.destinationModel.isFavorite)
        Positioned(
          top: 25,
          right: 25,
          child: GestureDetector(
            onTap: onHeartIconTapped,
            child: Container(
              padding: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                heartIcon,
                color: heartColor,
                size: 25,
              ),
            ),
          ),
        )
    ]);
  }
}
