import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kishan_practicle/dashboard/model/dashboard_response_model.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: Get.width * 0.32,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 10,
        children: [
          Stack(
            children: [
              Image.network(
                product.imageName ?? '',
                width: Get.width * 0.3,
                height: Get.width * 0.3,
                fit: BoxFit.cover,
              ),
              Positioned(
                left: 5,
                child: Chip(label: Text(product.priceCode ?? '--'), padding: EdgeInsets.all(2)),
              ),
            ],
          ),
          Text(product.name ?? '--'),
        ],
      ),
    );
  }
}
