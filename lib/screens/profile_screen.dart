import 'package:flutter/material.dart';
import 'package:travel_app/models/profile_model.dart';
import 'package:travel_app/widgets/profile_item.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  final List<ProfileModel> profileItems = [
    ProfileModel(
      icon: Icons.person_outline,
      value: 'Lena Hawthorne',
      onEditTap: () {},
    ),
    ProfileModel(
      icon: Icons.email_outlined,
      value: 'lena@example.com',
      onEditTap: () {},
    ),
    ProfileModel(
      icon: Icons.lock_outline,
      value: '*********',
      onEditTap: () {},
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            SizedBox(
              height: 10,
            ),
            Center(
              child: Text(
                'My Profile',
                style: TextStyle(
                  color: Color(0xff231212),
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Stack(
              children: [
                Center(
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: const DecorationImage(
                        image:
                            AssetImage('lib/assets/images/profile_image.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 8,
                  right: 90,
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: Color(0xff231212),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.edit,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Text(
              'Lena Hawthorne',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xff231212),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ...profileItems.map((item) => ProfileItem(profileModel: item)),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
              decoration: BoxDecoration(
                color: Color(0xffe3e6d0),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.logout,
                    color: Color(0xff231212),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        GestureDetector(
                          onTap: () {},
                          child: Text(
                            "Log Out",
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff231212),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ]),
    );
  }
}
