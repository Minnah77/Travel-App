import 'package:flutter/material.dart';
import 'package:travel_app/models/destination_model.dart';
import 'package:travel_app/widgets/destination_card.dart';

class DestinationListView extends StatelessWidget {
  const DestinationListView({super.key});

  final List<DestinationModel> destinations = const [
    DestinationModel(
        cityName: 'Kyoto, Japan',
        recomndedHotels: '8 traditional Ryokans',
        costPerDays: 'From \$2,100 / 9 days',
        image: 'lib/assets/images/kyoto.jpg'),
    DestinationModel(
        cityName: 'Banff, Canada',
        recomndedHotels: '12 lakeside lodges',
        costPerDays: 'From \$1,599 / 6 days',
        image: 'lib/assets/images/banff_canadajpg.jpg'),
    DestinationModel(
        cityName: 'Bora Bora, Tahiti',
        recomndedHotels: '5 exclusive bungalows',
        costPerDays: 'From \$4,200 / 5 days',
        image: 'lib/assets/images/bora_bora_tahitijpg.jpg'),
    DestinationModel(
        cityName: 'Amalfi Coast, Italy',
        recomndedHotels: '9 charming hotels',
        costPerDays: 'From \$2,300 / 7 days',
        image: 'lib/assets/images/Amalfi_italy.jpg'),
    DestinationModel(
        cityName: 'Patagonia, Argentina',
        recomndedHotels: '6 luxury estancias',
        costPerDays: 'From \$3,100 / 12 days',
        image: 'lib/assets/images/Patagonia-Argentina.jpeg'),
    DestinationModel(
        cityName: 'Bali, Indonesia',
        recomndedHotels: '20 wellness resorts',
        costPerDays: 'From \$1,499 / 10 days',
        image: 'lib/assets/images/bali_indonesia.jpg'),
    DestinationModel(
        cityName: 'New York City, USA',
        recomndedHotels: '30 high-rise penthouses',
        costPerDays: 'From \$1,950 / 5 days',
        image: 'lib/assets/images/new_york.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return SliverList(
        delegate: SliverChildBuilderDelegate(childCount: destinations.length,
            (context, index) {
      return DestinationCard(destinationModel: destinations[index]);
    }));
  }
}
