import 'package:flutter/material.dart';
import 'package:travel_app/models/destination_model.dart';
import 'package:travel_app/widgets/destination_card.dart';

class FavoritesListView extends StatefulWidget {
  const FavoritesListView({super.key});

  @override
  State<FavoritesListView> createState() => _FavoritesListViewState();
}

class _FavoritesListViewState extends State<FavoritesListView> {
  List<DestinationModel> favorites = [
    DestinationModel(
        color: Color(0xffeceaea),
        onHeartTapped: null,
        isFavorite: true,
        cityName: 'Kyoto, Japan',
        recomndedHotels: '12 lakeside lodges',
        costPerDays: 'From \$2,100 / 9 days',
        image: 'lib/assets/images/kyoto.jpg'),
    DestinationModel(
        color: Color(0xffeceaea),
        onHeartTapped: null,
        isFavorite: true,
        cityName: 'Banff, Canada',
        recomndedHotels: '12 lakeside lodges',
        costPerDays: 'From \$1,599 / 6 days',
        image: 'lib/assets/images/banff_canadajpg.jpg'),
    DestinationModel(
        color: Color(0xffeceaea),
        onHeartTapped: null,
        isFavorite: true,
        cityName: 'Amalfi Coast, Italy',
        recomndedHotels: '9 charming hotels',
        costPerDays: 'From \$2,300 / 7 days',
        image: 'lib/assets/images/Amalfi_italy.jpg'),
    DestinationModel(
        color: Color(0xffeceaea),
        onHeartTapped: null,
        isFavorite: true,
        cityName: 'Bora Bora, Tahiti',
        recomndedHotels: '5 exclusive bungalows',
        costPerDays: 'From \$4,200 / 5 days',
        image: 'lib/assets/images/bora_bora_tahitijpg.jpg'),
  ];

  void removeFavorite(int index) {
    final removedCity = favorites[index].cityName;
    setState(() {
      favorites.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$removedCity removed from favorites')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          return DestinationCard(
            destinationModel: favorites[index],
            onHeartTapped: () => removeFavorite(index),
          );
        });
  }
}
