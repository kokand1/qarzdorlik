import 'package:flutter/material.dart';
import 'package:qarz_oldi_berdi/appbar/draverlist.dart';
import 'package:qarz_oldi_berdi/navigator/constants/color.dart';

// ignore: camel_case_types
class pageClass1 extends StatefulWidget {
  const pageClass1({super.key});

  @override
  State<pageClass1> createState() => _pageClass1State();
}

// ignore: camel_case_types
class _pageClass1State extends State<pageClass1> {
  // ignore: prefer_const_constructors
  final tex = TextStyle(color: Colors.white, fontWeight: FontWeight.bold);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     drawer: const drawerlist(), // Siz yaratgan Drawer
      body: Stack(
        children: [
          Positioned(
              right: 0,
              left: 0,
              child: Container(
                height: 150,
                decoration: const BoxDecoration(
                    color: Color.fromARGB(255, 5, 41, 244),
                    borderRadius:
                        BorderRadius.only(bottomLeft: Radius.circular(50))),
                child: Expanded(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 35, left: 20),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Builder(
                                builder: (context) =>  InkWell(
                                  onTap: () {
                                  Scaffold.of(context).openDrawer(); // Drawer ochiladi
                                  },
                                  child: Container(
                                    // Wrap the Image.asset with a Container or a ClipRRect
                                    padding: const EdgeInsets.all(8.0),
                                    child: const ColorFiltered(
                                      colorFilter:
                                          ColorFilter.mode(oq, BlendMode.srcIn),
                                      child: Image(
                                        image: AssetImage(
                                            'assets/icon/hamburger.png'), // Load the new icon image
                                        width: 24, // Set the desired width
                                        height: 24, // Set the desired height
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              // ignore: sized_box_for_whitespace
                              Container(
                                  width: 75,
                                  child: const Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Icon(color: oq, Icons.share),
                                    ],
                                  )),
                            ]),
                      ),
                    ],
                  ),
                ),
              )),
          Positioned(
            top: 80,
            right: 0,
            left: 15,
            child: Container(
              decoration: const BoxDecoration(
                borderRadius:
                    BorderRadius.horizontal(left: Radius.circular(100)),
                color: Color.fromARGB(255, 246, 230, 230),
              ),
              height: 180,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Padding(
                      padding: EdgeInsets.all(15),
                      child: CircleAvatar(
                        radius: 75,
                      )),
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'good for you',
                          style: TextStyle(
                              fontSize: 25, fontWeight: FontWeight.bold),
                        ),
                    const    Text(
                            'scan your device for junk  \n that you can safely delete'),
                        Container(
                          width: 170,
                          height: 30,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            gradient: LinearGradient(
                              colors: [
                                Color.fromARGB(255, 5, 41, 244),
                                Colors.blue
                              ],
                            ),
                          ),
                          child: const Center(child: Text('clean')),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
