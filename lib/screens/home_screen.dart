import 'package:flutter/material.dart';
import 'package:travel_app/screens/search_screen.dart';
import 'package:travel_app/widgets/destination_list_view.dart';
import 'package:travel_app/widgets/region_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  final String heroTag = 'searchBarHero';

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        buildCollapsingHeader(context),
        SliverToBoxAdapter(child: RegionsWidget()),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Text(
              'Recommended',
              style: TextStyle(fontSize: 30, color: Color(0xff231212)),
            ),
          ),
        ),
        DestinationListView(),
      ],
    );
  }

  SliverAppBar buildCollapsingHeader(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.transparent,
      expandedHeight: 170.0,
      pinned: false,
      floating: true,
      snap: true,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: EdgeInsets.zero,
        centerTitle: true,
        background: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                  'lib/assets/images/f6cd2bae-0030-4c56-a039-ff4552311c4c.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(
                  height: 10,
                ),
                Text(
                  'PLAN YOUR',
                  style: TextStyle(
                    letterSpacing: 2,
                    color: Color(0xff231212),
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    height: 0.9,
                    fontFamily: 'Satoshi',
                  ),
                ),
                SizedBox(
                  height: 8,
                ),
                Text(
                  'ESCAPE',
                  style: TextStyle(
                      letterSpacing: 2,
                      color: Color(0xff231212),
                      fontSize: 40,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w400,
                      height: 0.9,
                      fontFamily: 'Satoshi'),
                ),
                SizedBox(height: 20),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const SearchScreen(),
                      ),
                    );
                  },
                  child: Hero(
                    tag: heroTag,
                    child: Material(
                      type: MaterialType.transparency,
                      child: Container(
                        height: 50,
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              spreadRadius: 1,
                              blurRadius: 5,
                            ),
                          ],
                        ),
                        child: Row(
                          children: <Widget>[
                            const Icon(Icons.search, color: Colors.black54),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                child: Text(
                                  'Where we go?',
                                  style: const TextStyle(
                                      color: Colors.black54, fontSize: 16),
                                ),
                              ),
                            ),
                            const Icon(Icons.tune, color: Colors.black54),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
