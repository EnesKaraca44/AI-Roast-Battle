import 'package:equatable/equatable.dart';

class RoastModel extends Equatable {
  final String id;
  final String metin;
  final String karakter;
  final String mod;
  final DateTime tarih;
  final bool favori;

  const RoastModel({
    required this.id,
    required this.metin,
    required this.karakter,
    required this.mod,
    required this.tarih,
    this.favori = false,
  });

  @override
  List<Object?> get props => [id, metin, karakter, mod, tarih, favori];

  RoastModel copyWith({bool? favori}) => RoastModel(
    id: id,
    metin: metin,
    karakter: karakter,
    mod: mod,
    tarih: tarih,
    favori: favori ?? this.favori,
  );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'metin': metin,
      'karakter': karakter,
      'mod': mod,
      'tarih': tarih.toIso8601String(),
      'favori': favori,
    };
  }

  factory RoastModel.fromJson(Map<String, dynamic> json) {
    return RoastModel(
      id: json['id'],
      metin: json['metin'],
      karakter: json['karakter'],
      mod: json['mod'],
      tarih: DateTime.parse(json['tarih']),
      favori: json['favori'] == true,
    );
  }
}
