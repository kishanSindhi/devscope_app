import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kishan_practicle/dashboard/widgets/category_widget.dart';

import 'controller/dashboard_controller.dart';
import 'model/dashboard_response_model.dart';

class DashboardScreen extends GetView<DashboardController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return controller.isLoading.value
          ? Material(child: Center(child: CircularProgressIndicator()))
          : DefaultTabController(
            length: controller.dashboardModel.value.result?.category?.length ?? 0,

            child: Scaffold(
              appBar: AppBar(
                title: Text("Dashboard"),
                bottom: TabBar(
                  isScrollable: true,
                  tabs: List.generate(
                    controller.dashboardModel.value.result?.category?.length ?? 0,
                    (int index) {
                      final cat =
                          controller.dashboardModel.value.result?.category?[index] ??
                          CategoryModel();
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(cat.name ?? ''),
                      );
                    },
                  ),
                ),
              ),
              body: Obx(() {
                if (controller.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                } else {
                  return TabBarView(
                    children: List.generate(
                      controller.dashboardModel.value.result?.category?.length ?? 0,
                      (int index) {
                        final cat =
                            controller.dashboardModel.value.result?.category?[index] ??
                            CategoryModel();
                        return CategoryWidget(cat: cat, key: ValueKey(index));
                      },
                    ),
                  );
                }
              }),
            ),
          );
    });
  }
}
