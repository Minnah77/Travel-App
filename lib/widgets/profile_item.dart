import 'package:flutter/material.dart';
import 'package:travel_app/models/profile_model.dart';

class ProfileItem extends StatelessWidget {
  const ProfileItem({super.key, required this.profileModel});
  final ProfileModel profileModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.only(bottom: 15.0),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
          decoration: BoxDecoration(
            color: Color(0xffe3e6d0),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              Icon(profileModel.icon, color: Color(0xff231212)),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(
                      profileModel.value,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff231212),
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: profileModel.onEditTap,
                child: const Padding(
                  padding: EdgeInsets.only(left: 10.0),
                  child: Icon(
                    Icons.edit_outlined,
                    color: Color(0xff231212),
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
