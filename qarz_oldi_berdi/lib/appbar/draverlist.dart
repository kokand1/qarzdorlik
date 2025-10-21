import 'package:flutter/material.dart';
import 'package:qarz_oldi_berdi/navigator/constants/color.dart';
import 'package:dio/dio.dart';

// ignore: camel_case_types
class drawerlist extends StatefulWidget {
  const drawerlist({super.key});

  @override
  State<drawerlist> createState() => _drawerlistState();
}

// ignore: camel_case_types
class _drawerlistState extends State<drawerlist> {
  double? mbKurs, olish;
  bool loading = true;
  String api = "https://cbu.uz/uz/arkhiv-kursov-valyut/json/";
  String kunkurs = "";
  List<dynamic> _currencyRates = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchKurs();
  }

  Future<void> fetchKurs() async {
    try {
      var dio = Dio();
      var response = await dio.get(
        api,
        options: Options(responseType: ResponseType.json),
      );

      if (response.statusCode == 200) {
        var data = response.data as List;
        var usd = data.firstWhere((e) => e['Ccy'] == 'USD');
        mbKurs = double.parse(usd['Rate']);
        kunkurs = usd["Date"];
        _currencyRates = data;

        const double fee = 0.0025; // 0.25 %
        // sotish = mbKurs! * (1 + fee);
        olish = mbKurs! * (1 - fee);
      }
    } catch (e) {
      // ignore: avoid_print
      print("Xatolik: $e");
    }

    setState(() {
      loading = false; // ma’lumot yangilandi
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        
        children: <Widget>[
          DrawerHeader(
            decoration: const BoxDecoration(
              color: kuk, // 'primaryColor' o'zgaruvchini o'zgartiring
            ),
            child: loading
                ? const Center(
                    child: CircularProgressIndicator(
                    color: oq,
                  ))
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Sotish: ${mbKurs!.toStringAsFixed(2)} so‘m",
                            style: const TextStyle(fontSize: 18, color: oq),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "Olish: ${olish!.toStringAsFixed(2)} so‘m",
                            style: const TextStyle(fontSize: 18, color: oq),
                          ),
                          Expanded(
                            child: SizedBox(
                              child: Align(
                                alignment: Alignment.bottomLeft,
                                child: Row(
                                  children: [
                                 const   Text("kun   ",style:  TextStyle(fontSize: 18, color: oq),),
                                    Container(
                                        decoration: BoxDecoration(
                                            color: oq,
                                            borderRadius: BorderRadius.circular(12)),
                                        
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 5),
                                          child: Text(kunkurs.toString(), style: const TextStyle(fontSize: 12, color: yashil),),
                                        )),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: IconButton(
                          onPressed: () {
                            setState(() {
                              loading =
                                  true; // refresh tugmasi bosilganda yuklanish holati
                                  _isLoading = true;
                            });
                            fetchKurs();
                          },
                          icon: const Icon(
                            Icons.refresh,
                            color: oq,
                          ),
                        ),
                      )
                    ],
                  ),
          ),
           Expanded(
             child: _isLoading
                       ? const SizedBox()
                       : ListView.builder(
                itemCount: _currencyRates.length,
                itemBuilder: (context, index) {
                  final rate = _currencyRates[index];
                  final double diff = double.tryParse(rate['Diff']) ??
                      0.0; // 'Diff' ni double ga o'zgartiramiz
                  final bool isPositive = diff > 0;
                 
                  return Padding(
                    padding: const EdgeInsets.only(top: 10,left: 20),
                    child: Container(
                      width: double.infinity,
                      height: 200,
                     decoration: const BoxDecoration(border: Border(bottom: BorderSide(width: 2))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('updated day\n${rate["Date"]}'),
                         const SizedBox(
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text('1 ${rate["Ccy"]}'),
                              Column(
                                children: [
                                  Row(
                                                                      children: [
                                  Text(
                                    rate['CcyNm_UZ'],
                                                                       //   style: textrang,
                                  ),
                                                                     const   SizedBox(
                                    width: 5,
                                  ),
                                  Text(
                                    '(${rate['Code']})',
                                   // style: textrang,
                                  ),
                                                                      ],
                                                                    ),
                                  Text(
                                    '${rate["Rate"]}',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 30),
                                  ),
                                ],
                              ),
                              Text(
                                '${isPositive ? '+' : ''}${rate["Diff"]}',
                                style: TextStyle(
                                    color: isPositive
                                        ? yashil
                                        : qizil),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
           ),
        ],
      ),
    );
  }
}
