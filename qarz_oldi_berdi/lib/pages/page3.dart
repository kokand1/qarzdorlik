import 'package:flutter/material.dart';
import 'package:qarz_oldi_berdi/appbar/app.dart';
import 'package:qarz_oldi_berdi/appbar/draverlist.dart';
import 'package:qarz_oldi_berdi/navigator/constants/color.dart';
import 'package:qarz_oldi_berdi/pages/page4/list.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:intl/intl.dart';

// ignore: camel_case_types
class pageClass3 extends StatefulWidget {
  const pageClass3({super.key});

  @override
  State<pageClass3> createState() => _pageClass3State();
}

// ignore: camel_case_types
class _pageClass3State extends State<pageClass3> {
   @override
  void initState() {
    super.initState();
    loadDebts();
  }

  Future<void> loadDebts() async {
    final prefs = await SharedPreferences.getInstance();
    final qarzlarJson = prefs.getStringList('qarzdorlar') ?? [];

    setState(() {
      qarzdorlar = qarzlarJson
          .map((json) => DebtData.fromJson(jsonDecode(json)))
          .toList();
    });
  }

//malumotni o'chirish
Future<void> removeQarzdor(int index) async {
  final prefs = await SharedPreferences.getInstance();

  // Eski ro‘yxatni olish
  final list = prefs.getStringList('qarzdorlar') ?? [];

  // Index bo‘yicha o‘chirish
  if (index >= 0 && index < list.length) {
    list.removeAt(index);
    await prefs.setStringList('qarzdorlar', list);
  }

  // UI ro‘yxatini yangilash
  setState(() {
    qarzdorlar.removeAt(index);
  });
}

//xammasini hisoblash
int getTotalMiqdor() {
  return qarzdorlar.fold<int>(0, (sum, item) => sum + (item.miqdor as int));
}



  Widget temqarzdorlar(int index) {
    final qarz = qarzdorlar[index];
    final miqdorFormatted =
        NumberFormat.decimalPattern('uz').format(qarz.miqdor);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onLongPress: () {
            // ❗ Tasdiqlovchi dialog
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text("Tasdiqlash"),
              content: Text("❗ \"${qarz.ism}\" qarzini o‘chirmoqchimisiz?"),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Bekor qilish
                  },
                  child: const Text("Yo‘q"),
                ),
                ElevatedButton(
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
         // removeQarzdor(index);
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color:ochkulrang ,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("👤 ${qarz.ism}",
                  style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text(" $miqdorFormatted UZS",
                  style: const TextStyle(fontSize: 20)),
              if (qarz.izoh.isNotEmpty)
                Text("📝 ${qarz.izoh}", style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 6),
              if (qarz.kun != null)
                Text(
                  "📅 Olingan: ${DateFormat('dd.MMM.yyyy').format(qarz.kun!)}",
                  style: const TextStyle(fontSize: 16),
                ),
              if (qarz.kun1 != null)
                Text(
                  "⏳ Muddat: ${DateFormat('dd.MMM.yyyy').format(qarz.kun1!)}",
                  style:
                      const TextStyle(fontSize: 16, color: Colors.black54),
                ),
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
      appBar: appbar(titleText: "Jami berilgan $totalFormatted UZS"),
      drawer: const drawerlist(),
      body: ListView.builder(
                itemCount: qarzdorlar.length,
                itemBuilder: (context, index) {
                return temqarzdorlar(index);
              },),
    );
  }
}
