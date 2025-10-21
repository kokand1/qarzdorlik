import 'package:flutter/material.dart';
import 'package:qarz_oldi_berdi/navigator/constants/color.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (BuildContext context) {
        return IconButton(
          icon: Container(
            // Wrap the Image.asset with a Container or a ClipRRect
            padding: const EdgeInsets.all(8.0),
            child: const ColorFiltered(
              colorFilter: ColorFilter.mode(oq, BlendMode.srcIn),
              child: Image(
                image: AssetImage(
                    'assets/icon/hamburger.png'), // Load the new icon image
                width: 24, // Set the desired width
                height: 24, // Set the desired height
              ),
            ),
          ),
          onPressed: () {
            Scaffold.of(context).openDrawer(); // Open the drawer
          },
        );
      },
    );
  }
}
