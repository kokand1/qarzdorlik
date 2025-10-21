import 'package:flutter/material.dart';


import 'navigator/constants/color.dart';
import 'navigator/constants/text_style.dart';
import 'navigator/data/model.dart';
import 'navigator/widgets/custom_paint.dart';
import 'pages/page1.dart';
import 'pages/page2.dart';
import 'pages/page3.dart';
import 'pages/page4/page4.dart';

class QurUniHomePage extends StatefulWidget {
  const QurUniHomePage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _QurUniHomePageState createState() => _QurUniHomePageState();
}

class _QurUniHomePageState extends State<QurUniHomePage> {
  int tanlangaButton = 0;
  final List<Widget> pages = [
    const pageClass1(),
    const pageClass2(),
    const pageClass3(),
    const pageclass4(),
  ];
@override
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            bottom: 80, // Leave space for the navigation bar
            child: pages[tanlangaButton], // Display the selected page
          ),
          Positioned(
            bottom: 20, // Place the navigation bar at the bottom
            left: 20,
            right: 20,
            child: navigationBar(),
          ),
        ],
      ),
    );
  }

  AnimatedContainer navigationBar() {
    return AnimatedContainer(
      height: 70.0,
      duration: const Duration(seconds: 2),
      decoration: BoxDecoration(
        color: kulrang,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(tanlangaButton == 0 ? 0.0 : 20.0),
          topRight:
              Radius.circular(tanlangaButton == navBtn.length - 1 ? 0.0 : 20.0),
          bottomRight:
              Radius.circular(tanlangaButton == navBtn.length - 1 ? 0.0 : 20.0),
          bottomLeft: Radius.circular(tanlangaButton == 0 ? 0.0 : 20.0),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int i = 0; i < navBtn.length; i++)
            GestureDetector(
              onTap: () => setState(() => tanlangaButton = i),
              child: iconBtn(i),
            ),
        ],
      ),
    );
  }

  Widget iconBtn(int i) {
    bool isActive = tanlangaButton == i ? true : false;
    var height = isActive ? 70.0 : 0.0;
    var width = isActive ? 60.0 : 0.0;
    
    return Container( color: Colors.transparent, width: MediaQuery.of(context).size.width * 0.2,
  height: double.infinity, // navigationBar balandligidan foydalanadi
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: AnimatedContainer(
              height: height,
              width: width,
              duration: const Duration(seconds: 1),
              child: isActive
                  ? CustomPaint(
                      painter: ButtonNotch(),
                    )
                  : const SizedBox(),
            ),
          ),
          Image.asset(
            navBtn[i].rasm,
            color: isActive ? kuk : tuqkuk,
            scale: 20,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Text(
              navBtn[i].name,
              style: isActive ? bntText.copyWith(color: kuk) : bntText,
            ),
          ),
        ],
      ),
    );
  }
}
