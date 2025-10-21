import 'package:flutter/material.dart';
import 'package:qarz_oldi_berdi/appbar/app.dart';
import 'package:qarz_oldi_berdi/appbar/draverlist.dart';
import 'package:qarz_oldi_berdi/navigator/constants/color.dart';
import 'package:qarz_oldi_berdi/pages/page4/dialog.dart';
import 'package:qarz_oldi_berdi/pages/page4/list.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
// ignore: camel_case_types
class pageclass4 extends StatefulWidget {
  const pageclass4({super.key});

  @override
  State<pageclass4> createState() => _pageclass4State();
}

// ignore: camel_case_types
class _pageclass4State extends State<pageclass4> {
  

  @override
  void initState() {
   
    super.initState();
    loadDebts();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbar(titleText: "",),
      drawer: const drawerlist(),
      body: const Center(child: Text("bu sahifada siz faqat \nqarzdorliklarni kiritishingiz mumkin"),),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: FloatingActionButton(backgroundColor: kulrang, onPressed: (){
          dialog(context);
        },child: const Icon(Icons.add),),
      ),
    );
  }
}




Future<void> loadDebts() async {
  final prefs = await SharedPreferences.getInstance();

  final qarzlarJson = prefs.getStringList('qarzlarim') ?? [];
  final qarzdorlarJson = prefs.getStringList('qarzdorlar') ?? [];

  
  qarzlarim = qarzlarJson
      .map((json) => DebtData.fromJson(jsonDecode(json)))
      .toList();

  qarzdorlar = qarzdorlarJson
      .map((json) => DebtData.fromJson(jsonDecode(json)))
      .toList();   

}