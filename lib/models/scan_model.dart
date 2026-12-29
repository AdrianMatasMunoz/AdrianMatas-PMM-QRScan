import 'dart:convert';

import 'package:google_maps_flutter/google_maps_flutter.dart' show LatLng;

class ScanModel {
    int? id;
    String? tipus;
    String valor;

    ScanModel({
        this.id,
        this.tipus,
        required this.valor,
    }) {
      if(valor.startsWith("http")) {
        tipus = "http";
      } else {
        tipus = "geo";
      }
    }

    String? get url {
      if(tipus == "http") {
        String fix = valor.split("://")[1];
        return fix.endsWith("/") ? fix.substring(0, fix.length-1) : fix;
      }
      return null;
    }

    LatLng getLatLng() {
      final latLngSplit = valor.substring(4).split(",");
      return LatLng(double.parse(latLngSplit[0]), double.parse(latLngSplit[1]));
    }

    factory ScanModel.fromJson(String str) => ScanModel.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory ScanModel.fromMap(Map<String, dynamic> json) => ScanModel(
        id: json["id"],
        tipus: json["tipus"],
        valor: json["valor"],
    );

    Map<String, dynamic> toMap() => {
        "id": id,
        "tipus": tipus,
        "valor": valor,
    };
}
