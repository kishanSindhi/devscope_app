import 'dart:developer';

import 'package:get/get.dart';
import 'package:kishan_practicle/dashboard/model/dashboard_response_model.dart';
import 'package:kishan_practicle/dashboard/model/product_listing.dart';
import 'package:kishan_practicle/services/api_service.dart';

class DashboardController extends GetxController {
  Rx<DashboardModel> dashboardModel = DashboardModel.fromJson({}).obs;
  RxBool isLoading = false.obs;
  RxBool isLoadingMore = false.obs;

  @override
  void onInit() {
    super.onInit();
    init();
  }

  void init() {
    getDashboardData();
  }

  Future<void> getDashboardData({int? page, int? categoryId, int? subCatId}) async {
    try {
      if (page == null) {
        isLoading.value = true;
      } else {
        isLoadingMore.value = true;
      }
      final formData = {
        if (page != null) ...{'PageIndex': page},
        if (categoryId != null) ...{'CategoryId': categoryId},
        if (subCatId != null) ...{'SubCategoryId': subCatId},
      };
      log("Calling api with $formData");

      final response = await Get.find<ApiService>().request(
        '/Product/DashBoard',
        DioMethod.post,
        formData: formData,
        contentType: 'application/json',
      );
      log("$response", name: "Response");
      if (response.statusCode == 200) {
        final dashboard = DashboardModel.fromJson(response.data);
        if (page == null) {
          dashboardModel.value = dashboard;
        } else {
          dashboardModel.value.result?.category?.forEach((CategoryModel category) {
            if (dashboard.result?.category?.isNotEmpty == true && category.id == categoryId) {
              category.subCategories?.addAll(dashboard.result?.category?.first.subCategories ?? []);
            }
          });
        }
        dashboardModel.refresh();
      } else {
        Get.snackbar("Failed to fetch Data", response.statusMessage ?? 'Please try again later');
      }
    } catch (e) {
      log('Network error occurred: $e');
      Get.snackbar("Failed to fetch Data", 'Please try again later');
    } finally {
      if (page == null) {
        isLoading.value = false;
      } else {
        isLoadingMore.value = false;
      }
    }
  }

  Future<void> getProductList({int? page, int? subCatId}) async {
    try {
      final formData = {
        if (page != null) ...{'PageIndex': page},
        if (subCatId != null) ...{'SubCategoryId': subCatId},
      };
      log("Calling api with $formData");

      final response = await Get.find<ApiService>().request(
        '/Product/ProductList',
        DioMethod.post,
        formData: formData,
        contentType: 'application/json',
      );
      log("$response", name: "Response");
      if (response.statusCode == 200) {
        final product = ProductListing.fromJson(response.data);
        dashboardModel.value.result?.category?.forEach((CategoryModel category) {
          category.subCategories?.forEach((subCat) {
            if (subCat.id == subCatId) {
              subCat.product?.addAll(product.result ?? []);
            }
          });
        });
        dashboardModel.refresh();
      } else {
        Get.snackbar("Failed to fetch Data", response.statusMessage ?? 'Please try again later');
      }
    } catch (e) {
      log('Network error occurred: $e');
      Get.snackbar("Failed to fetch Data", 'Please try again later');
    }
  }
}
