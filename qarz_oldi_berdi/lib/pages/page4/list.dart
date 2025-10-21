List qarzdorlar = [];
List qarzlarim = []; 

class DebtData {
  final String ism;
  final int miqdor;
  final String izoh;
  final DateTime? kun;
  final DateTime? kun1;

  DebtData({
    required this.ism,
    required this.miqdor,
    required this.izoh,
     this.kun,
     this.kun1,

  });
  

  Map<String, dynamic> toJson() => {
        'ism': ism,
        'miqdor': miqdor,
        'izoh': izoh,
        'kun': kun?.toIso8601String(),
        'kun1': kun1?.toIso8601String(),
      };

  factory DebtData.fromJson(Map<String, dynamic> json) => DebtData(
        ism: json['ism'],
        miqdor: json['miqdor'],
        izoh: json['izoh'],
        kun: json['kun'] != null ? DateTime.parse(json['kun']) : null,
        kun1: json['kun1'] != null ? DateTime.parse(json['kun1']) : null,
      );


}
