import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qarz_oldi_berdi/appbar/app.dart';
import 'package:qarz_oldi_berdi/appbar/draverlist.dart';
import 'package:qarz_oldi_berdi/navigator/constants/color.dart';
import 'package:qarz_oldi_berdi/pages/page4/list.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:percent_indicator/percent_indicator.dart';

// ignore: camel_case_types
class pageClass2 extends StatefulWidget {
  const pageClass2({super.key});

  @override
  State<pageClass2> createState() => _pageClass2State();
}

// ignore: camel_case_types
class _pageClass2State extends State<pageClass2> {
  @override
  void initState() {
    super.initState();
    loadDebts();
  }

  Future<void> loadDebts() async {
    final prefs = await SharedPreferences.getInstance();
    final qarzlarJson = prefs.getStringList('qarzlarim') ?? [];

    setState(() {
      qarzlarim = qarzlarJson
          .map((json) => DebtData.fromJson(jsonDecode(json)))
          .toList();
    });
  }

  Future<void> removeQarzdor(int index) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('qarzlarim') ?? [];

    if (index >= 0 && index < list.length) {
      list.removeAt(index);
      await prefs.setStringList('qarzlarim', list);
    }

    setState(() {
      qarzlarim.removeAt(index);
    });
  }

  int getTotalMiqdor() {
    return qarzlarim.fold<int>(0, (sum, item) => sum + (item.miqdor as int));
  }

  Widget temqarzlarim(int index) {
    final qarz = qarzlarim[index];
    final miqdorFormatted =
        NumberFormat.decimalPattern('uz').format(qarz.miqdor);

    DateTime normalize(DateTime dt) => DateTime(dt.year, dt.month, dt.day);

    final DateTime bugun = normalize(DateTime.now());
    final DateTime? boshlanish = qarz.kun != null ? normalize(qarz.kun!) : null;
    final DateTime? tugash = qarz.kun1 != null ? normalize(qarz.kun1!) : null;

    double percent = 1.0;
    String centerText = "";

    if (boshlanish != null && tugash != null) {
      final totalDays = tugash.difference(boshlanish).inDays;
      final remainingDays = tugash.difference(bugun).inDays;

      if (totalDays > 0) {
        percent = remainingDays / totalDays;
        if (percent < 0) percent = 0;
        if (percent > 1) percent = 1;
        centerText = "$remainingDays kun";
      } else {
        percent = 0;
        centerText = "Tugagan";
      }
    } else {
      centerText = "—";
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onLongPress: () {},
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: ochkulrang,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("👤 ${qarz.ism}",
                      style: const TextStyle(
                          fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Text("Miqdor:",
                          style: TextStyle(fontSize: 20, color: kuk)),
                      const SizedBox(
                        width: 10,
                      ),
                      Text("$miqdorFormatted UZS",
                          style: const TextStyle(fontSize: 20)),
                    ],
                  ),
                  if (qarz.izoh.isNotEmpty)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Izoh:",
                            style: TextStyle(fontSize: 20, color: kuk)),
                        const SizedBox(
                          width: 10,
                        ),
                        SizedBox(
                            width: MediaQuery.of(context).size.width * 0.5,
                            child: Text("${qarz.izoh}",
                                style: const TextStyle(fontSize: 20))),
                      ],
                    ),
                  //  const SizedBox(height: 6),
                  if (qarz.kun != null)
                    Row(
                      children: [
                        const Text("Olingan::",
                            style: TextStyle(fontSize: 20, color: kuk)),
                        const SizedBox(
                          width: 10,
                        ),
                        Text(
                          DateFormat('dd.MMM.yyyy').format(qarz.kun!),
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  if (qarz.kun1 != null)
                    Row(
                      children: [
                        const Text("Muddat::",
                            style: TextStyle(fontSize: 20, color: kuk)),
                        const SizedBox(
                          width: 10,
                        ),
                        Text(
                          DateFormat('dd.MMM.yyyy').format(qarz.kun1!),
                          style: const TextStyle(
                              fontSize: 16, color: Colors.black54),
                        ),
                      ],
                    ),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // ignore: avoid_unnecessary_containers
                  if (boshlanish != null && tugash != null)
                    CircularPercentIndicator(
                        radius: 30,
                        animation: true,
                        animationDuration: 1200,
                        percent: percent,
                        center: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // ignore: prefer_const_constructors
                            if (centerText == "0 kun")
                              // ignore: prefer_const_constructors
                              Text(
                                "Muddat tugadi",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10.0),
                                    textAlign: TextAlign.center,
                              )
                            else
                              Text(
                                centerText,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10.0),
                                textAlign: TextAlign.center,
                              )
                          ],
                        ),
                        circularStrokeCap: CircularStrokeCap.round,
                        backgroundColor: kulrang,
                        progressColor: percent < 0.1
                            ? Colors.red
                            : percent < 0.6
                                ? kuk
                                : tuqkuk),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                  IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text("Tasdiqlash"),
                            content: Text(
                                "❗ \"${qarz.ism}\" qarzini o‘chirmoqchimisiz?"),
                            actions: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: yashil, // tugma foni
                                  foregroundColor: Colors.white, // matn rangi
                                ),
                                onPressed: () {
                                  Navigator.pop(context); // Bekor qilish
                                },
                                child: const Text("Yo‘q"),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: qizil, // tugma foni
                                  foregroundColor: Colors.white, // matn rangi
                                ),
                                onPressed: () {
                                  removeQarzdor(index);
                                  Navigator.pop(context); // Dialogni yopish
                                },
                                child: const Text("Ha, o‘chirish"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    icon: const Icon(CupertinoIcons.delete, color: qizil),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalFormatted =
        NumberFormat.decimalPattern('uz').format(getTotalMiqdor());

    return Scaffold(
      appBar: appbar(
        titleText: "Jami $totalFormatted UZS",
      ),
      drawer: const drawerlist(),
      body: ListView.builder(
        itemCount: qarzlarim.length,
        itemBuilder: (context, index) {
          return temqarzlarim(index);
        },
      ),
    );
  }
}
