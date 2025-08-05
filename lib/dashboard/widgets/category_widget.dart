import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kishan_practicle/dashboard/model/dashboard_response_model.dart';
import 'package:kishan_practicle/dashboard/widgets/sub_category_widget.dart';

import '../controller/dashboard_controller.dart';

class CategoryWidget extends StatefulWidget {
  CategoryWidget({super.key, required this.cat});
  final CategoryModel cat;

  @override
  State<CategoryWidget> createState() => _CategoryWidgetState();
}

class _CategoryWidgetState extends State<CategoryWidget> {
  final ScrollController _scrollController = ScrollController();
  final controller = Get.find<DashboardController>();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() async {
      if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
        // on bottom scroll API Call until last page
        widget.cat.page += 1;
        controller.getDashboardData(page: widget.cat.page, categoryId: widget.cat.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget.cat.subCategories?.isNotEmpty == true,
      replacement: Center(child: Text("No data")),
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemBuilder: (context, index) {
                final subCat = widget.cat.subCategories![index];
                return SubCategoryWidget(subCategory: subCat);
              },
              itemCount: widget.cat.subCategories?.length ?? 0,
            ),
          ),
          Obx(() {
            return Visibility(
              visible: controller.isLoadingMore.value,
              child: CircularProgressIndicator(),
            );
          }),
        ],
      ),
    );
  }
}
