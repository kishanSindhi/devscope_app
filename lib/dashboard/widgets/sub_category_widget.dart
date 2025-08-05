import 'package:dynamic_height_list_view/dynamic_height_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kishan_practicle/dashboard/controller/dashboard_controller.dart';
import 'package:kishan_practicle/dashboard/model/dashboard_response_model.dart';
import 'package:kishan_practicle/dashboard/widgets/profuct_widget.dart';

class SubCategoryWidget extends StatefulWidget {
  const SubCategoryWidget({super.key, required this.subCategory});
  final SubCategory subCategory;

  @override
  State<SubCategoryWidget> createState() => _SubCategoryWidgetState();
}

class _SubCategoryWidgetState extends State<SubCategoryWidget> {
  final ScrollController _scrollController = ScrollController();
  final controller = Get.find<DashboardController>();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() async {
      if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
        // on bottom scroll API Call until last page
        widget.subCategory.page += 1;
        controller.getProductList(page: widget.subCategory.page, subCatId: widget.subCategory.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.subCategory.name ?? '--',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
        ),
        DynamicHeightListView<Product>(
          controller: _scrollController,
          items: widget.subCategory.product ?? [],
          itemPadding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
          itemBuilder: (context, product) => ProductCard(product: product),
        ),
      ],
    );
  }
}
