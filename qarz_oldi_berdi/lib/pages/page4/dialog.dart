import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qarz_oldi_berdi/navigator/constants/color.dart';
import 'package:qarz_oldi_berdi/pages/page4/list.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> dialog(BuildContext context) async {
  DateTime? olingankun;
  DateTime? berilishkuni;
  final nameController = TextEditingController();
  final amountController = TextEditingController();
  final descriptionController = TextEditingController();
  String groupValue = "toMe"; // boshlang‘ich tanlov

  await showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: const Text("Qarz qo‘shish"),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(
                    children: [
                      RadioListTile<String>(
                        title: const Text("Qarz olyapman"),
                        value: "toMe",
                        groupValue: groupValue,
                        onChanged: (value) {
                          setState(() {
                            groupValue = value!;
                          });
                        },
                      ),
                      RadioListTile<String>(
                        title: const Text("Qarz beryapman"),
                        value: "byMe",
                        groupValue: groupValue,
                        onChanged: (value) {
                          setState(() {
                            groupValue = value!;
                          });
                        },
                      ),
                    ],
                  ),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: "Ism [talab qilinadi]",
                    ),
                  ),
                  TextField(
                    controller: amountController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Miqdorni 000 kam kiriting [talab qilinadi]",
                      suffixText: "UZS",
                    ),
                  ),
                  TextField(
                    controller: descriptionController,
                    decoration: const InputDecoration(
                      labelText: "qo'shimcha malumot",
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Text("olingan kun: "),
                      Expanded(
                        child: GestureDetector(
                          onTap: () async {
                            DateTime? date = await showDatePicker(
                              context: context,
                              initialDate: olingankun ?? DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100),
                            );

                            if (date != null) {
                              setState(() {
                                olingankun = date;
                              });
                            }
                          },
                          child: Container(
                            height: 30,
                            color: kulrang,
                            child: Center(
                              child: Text(
                                olingankun != null
                                    ? DateFormat("yyyy-MM-dd")
                                        .format(olingankun!)
                                    : "Sanani tanlang",
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Text("qaytarish kun: "),
                      Expanded(
                        child: GestureDetector(
                          onTap: () async {
                            DateTime? date = await showDatePicker(
                              context: context,
                              initialDate: berilishkuni ?? DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100),
                            );

                            if (date != null) {
                              setState(() {
                                berilishkuni = date;
                              });
                              // ignore: avoid_print
                              print("Tanlangan sana: $date");
                            }
                          },
                          child: Container(
                            height: 30,
                            color: kulrang,
                            child: Center(
                              child: Text(
                                berilishkuni != null
                                    ? DateFormat("yyyy-MM-dd")
                                        .format(berilishkuni!)
                                    : "Sanani tanlang",
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Bekor qilish"),
              ),
              ElevatedButton(
                child: const Text("Saqlash"),
               onPressed: () async {
  final ism = nameController.text.trim();
  final miqdorText = amountController.text.trim();

  // ✅ 1. Tekshiruv: ism va miqdor bo‘sh bo‘lmasligi kerak
  if (ism.isEmpty || miqdorText.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("❗ Ism va miqdor bo‘sh bo‘lmasligi kerak!"),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 2),
      ),
    );
    return; // 🔒 Saqlashni to‘xtatamiz
  }

  // ✅ 2. Ma'lumotlarni tayyorlash
  final DateTime finalOlinganKun = olingankun ?? DateTime.now();

  final newDebt = DebtData(
    ism: ism,
    miqdor: int.tryParse(miqdorText) ?? 0,
    izoh: descriptionController.text,
    kun: finalOlinganKun,
    kun1: berilishkuni,
  );

  // ✅ 3. Listga qo‘shish
  setState(() {
    if (groupValue == 'toMe') {
      qarzlarim.add(newDebt);
    } else {
      qarzdorlar.add(newDebt);
    }
  });

  // ✅ 4. Shared Preferences-ga yozish
  final prefs = await SharedPreferences.getInstance();
  final key = groupValue == 'toMe' ? 'qarzlarim' : 'qarzdorlar';

  List<String> oldList = prefs.getStringList(key) ?? [];
  oldList.add(jsonEncode(newDebt.toJson()));
  await prefs.setStringList(key, oldList);

  // ✅ 5. SnackBar
  // ignore: use_build_context_synchronously
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("✅ Ma'lumot saqlandi!", style: TextStyle(color: Colors.white)),
      backgroundColor: Colors.green,
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.only(
        top: kToolbarHeight + 10,
        left: 16,
        right: 16,
      ),
      duration: Duration(seconds: 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    ),
  );

  
  // ignore: use_build_context_synchronously
  Navigator.pop(context);
  
},

              ),
            ],
          );
        },
      );
    },
  );
}
