import 'package:flutter/material.dart';

class RegionsWidget extends StatelessWidget {
  const RegionsWidget({super.key});
  final List<String> regions = const [
    'Africa',
    'Asia',
    'Europe',
    'States',
    'Canada',
    'South America',
    'Australia'
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 20,
        bottom: 15,
      ),
      child: Container(
        height: 50.0,
        padding: EdgeInsets.only(
          left: 10.0,
          right: 20.0,
        ),
        child: ListView.builder(
            physics: const ScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemCount: regions.length,
            itemBuilder: (context, index) {
              return Padding(
                  padding: const EdgeInsets.only(right: 10.0),
                  child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        fixedSize: Size(100, 70),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25.0),
                        ),
                        side: const BorderSide(
                            color: Color(0xff231212), width: 1.3),
                        backgroundColor: Colors.white,
                      ),
                      child: Text(regions[index],
                          style: const TextStyle(
                            color: Color(0xff231212),
                            fontSize: 15,
                          )),
                      onPressed: () {}));
            }),
      ),
    );
  }
}
