import 'package:flutter/material.dart';
import 'package:qarz_oldi_berdi/navigator/constants/color.dart';

import 'draver.dart';


// ignore: camel_case_types
class appbar extends AppBar {
  appbar({super.key, required String titleText})
      : super(
          shape: const OutlineInputBorder(
            borderSide: BorderSide(color: kuk),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
          ),
          title: Text(
            titleText,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: oq),
          ),
          centerTitle: true,
          backgroundColor: kuk,
          toolbarHeight: 75,
          leading: const CustomDrawer(),
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 15),
              child: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.share),
              ),
            )
          ],
        );
}
