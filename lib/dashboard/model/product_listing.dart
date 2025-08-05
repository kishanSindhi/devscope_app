// To parse this JSON data, do
//
//     final productListing = productListingFromJson(jsonString);

import 'dart:convert';

import 'package:kishan_practicle/dashboard/model/dashboard_response_model.dart';

ProductListing productListingFromJson(String str) => ProductListing.fromJson(json.decode(str));

String productListingToJson(ProductListing data) => json.encode(data.toJson());

class ProductListing {
  int? status;
  String? message;
  List<Product>? result;

  ProductListing({this.status, this.message, this.result});

  factory ProductListing.fromJson(Map<String, dynamic> json) => ProductListing(
    status: json["Status"],
    message: json["Message"],
    result:
        json["Result"] == null
            ? []
            : List<Product>.from(json["Result"]!.map((x) => Product.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "Status": status,
    "Message": message,
    "Result": result == null ? [] : List<dynamic>.from(result!.map((x) => x.toJson())),
  };
}
