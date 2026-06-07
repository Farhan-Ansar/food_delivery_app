import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/category_model.dart';
import '../model/product_model.dart';
import '../service/product_service.dart';

class ProductController extends GetxController {
  final ProductService _productService;

  ProductController(this._productService);

  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxList<ProductModel> filteredProducts = <ProductModel>[].obs;
  final RxList<ProductModel> featuredProducts = <ProductModel>[].obs;

  final RxString selectedCategoryId = 'all'.obs;
  final RxString selectedSort = 'recommended'.obs;
  final RxString searchQuery = ''.obs;

  final RxBool onlyAvailable = false.obs;
  final RxBool isLoading = true.obs;
  final RxBool isSubmitting = false.obs;
  final RxString errorMessage = ''.obs;

  final productNameController = TextEditingController();
  final productDescriptionController = TextEditingController();
  final productPriceController = TextEditingController();
  final productDiscountPriceController = TextEditingController();
  final productImageUrlController = TextEditingController();
  final productCategoryController = TextEditingController();
  final productRestaurantController = TextEditingController();
  final productRatingController = TextEditingController(text: '4.5');
  final productReviewsController = TextEditingController(text: '0');
  final productPrepTimeController = TextEditingController();
  final productCaloriesController = TextEditingController(text: '0');
  final productTagsController = TextEditingController();

  final RxBool formIsAvailable = true.obs;
  final RxBool formIsFeatured = false.obs;
  final RxBool formIsPopular = false.obs;

  StreamSubscription<List<CategoryModel>>? _categorySubscription;
  StreamSubscription<List<ProductModel>>? _productSubscription;

  @override
  void onInit() {
    super.onInit();
    loadCatalog();
  }

  void loadCatalog() {
    isLoading.value = true;
    errorMessage.value = '';

    _categorySubscription = _productService.watchCategories().listen(
          (items) {
        categories.assignAll(items);
      },
      onError: (_) {
        errorMessage.value = 'Categories could not be loaded.';
      },
    );

    _productSubscription = _productService.watchProducts().listen(
          (items) {
        products.assignAll(items);
        featuredProducts.assignAll(
          items.where((item) => item.isFeatured && item.isAvailable).toList(),
        );
        applyFilters();
        isLoading.value = false;
      },
      onError: (_) {
        errorMessage.value = 'Products could not be loaded.';
        isLoading.value = false;
      },
    );
  }

  void changeCategory(String categoryId) {
    selectedCategoryId.value = categoryId;
    applyFilters();
  }

  void changeSearch(String value) {
    searchQuery.value = value;
    applyFilters();
  }

  void changeSort(String value) {
    selectedSort.value = value;
    applyFilters();
  }

  void toggleOnlyAvailable() {
    onlyAvailable.value = !onlyAvailable.value;
    applyFilters();
  }

  void clearFilters() {
    selectedCategoryId.value = 'all';
    selectedSort.value = 'recommended';
    searchQuery.value = '';
    onlyAvailable.value = false;
    applyFilters();
  }

  void applyFilters() {
    final query = searchQuery.value.trim().toLowerCase();
    final categoryId = selectedCategoryId.value;

    final result = products.where((product) {
      final matchesCategory =
          categoryId == 'all' || product.categoryId == categoryId;

      final matchesSearch = query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          product.description.toLowerCase().contains(query) ||
          product.categoryName.toLowerCase().contains(query) ||
          product.restaurantName.toLowerCase().contains(query) ||
          product.tags.any((tag) => tag.toLowerCase().contains(query));

      final matchesAvailability = !onlyAvailable.value || product.isAvailable;

      return matchesCategory && matchesSearch && matchesAvailability;
    }).toList();

    if (selectedSort.value == 'recommended') {
      result.sort((a, b) {
        final aScore = _recommendedScore(a);
        final bScore = _recommendedScore(b);
        return bScore.compareTo(aScore);
      });
    }

    if (selectedSort.value == 'price_low') {
      result.sort((a, b) => a.finalPrice.compareTo(b.finalPrice));
    }

    if (selectedSort.value == 'price_high') {
      result.sort((a, b) => b.finalPrice.compareTo(a.finalPrice));
    }

    if (selectedSort.value == 'rating') {
      result.sort((a, b) => b.rating.compareTo(a.rating));
    }

    if (selectedSort.value == 'newest') {
      result.sort((a, b) {
        final aDate = a.createdAt ?? DateTime(2000);
        final bDate = b.createdAt ?? DateTime(2000);
        return bDate.compareTo(aDate);
      });
    }

    filteredProducts.assignAll(result);
  }

  Future<void> addProduct() async {
    final name = productNameController.text.trim();
    final description = productDescriptionController.text.trim();
    final category = productCategoryController.text.trim();
    final restaurant = productRestaurantController.text.trim();
    final prepTime = productPrepTimeController.text.trim();

    if (name.isEmpty ||
        description.isEmpty ||
        category.isEmpty ||
        restaurant.isEmpty ||
        prepTime.isEmpty ||
        productPriceController.text.trim().isEmpty) {
      Get.snackbar('Required', 'Please fill all required fields');
      return;
    }

    final price = double.tryParse(productPriceController.text.trim());
    final discountPrice =
    double.tryParse(productDiscountPriceController.text.trim());
    final rating = double.tryParse(productRatingController.text.trim()) ?? 0;
    final reviews = int.tryParse(productReviewsController.text.trim()) ?? 0;
    final calories = int.tryParse(productCaloriesController.text.trim()) ?? 0;

    if (price == null || price <= 0) {
      Get.snackbar('Invalid Price', 'Please enter a valid price');
      return;
    }

    final tags = productTagsController.text
        .split(',')
        .map((tag) => tag.trim())
        .where((tag) => tag.isNotEmpty)
        .toList();

    try {
      isSubmitting.value = true;

      await _productService.createProduct(
        name: name,
        description: description,
        price: price,
        discountPrice: discountPrice,
        imageUrl: productImageUrlController.text,
        categoryName: category,
        restaurantName: restaurant,
        rating: rating,
        reviewsCount: reviews,
        preparationTime: prepTime,
        calories: calories,
        tags: tags,
        isAvailable: formIsAvailable.value,
        isFeatured: formIsFeatured.value,
        isPopular: formIsPopular.value,
      );

      clearProductForm();
      Get.back();
      Get.snackbar('Success', 'Product added successfully');
    } catch (_) {
      Get.snackbar('Error', 'Product could not be added');
    } finally {
      isSubmitting.value = false;
    }
  }

  void clearProductForm() {
    productNameController.clear();
    productDescriptionController.clear();
    productPriceController.clear();
    productDiscountPriceController.clear();
    productImageUrlController.clear();
    productCategoryController.clear();
    productRestaurantController.clear();
    productRatingController.text = '4.5';
    productReviewsController.text = '0';
    productPrepTimeController.clear();
    productCaloriesController.text = '0';
    productTagsController.clear();
    formIsAvailable.value = true;
    formIsFeatured.value = false;
    formIsPopular.value = false;
  }

  int _recommendedScore(ProductModel product) {
    var score = 0;

    if (product.isFeatured) score += 30;
    if (product.isPopular) score += 20;
    if (product.isAvailable) score += 10;

    score += (product.rating * 10).toInt();

    return score;
  }

  @override
  void onClose() {
    _categorySubscription?.cancel();
    _productSubscription?.cancel();
    productNameController.dispose();
    productDescriptionController.dispose();
    productPriceController.dispose();
    productDiscountPriceController.dispose();
    productImageUrlController.dispose();
    productCategoryController.dispose();
    productRestaurantController.dispose();
    productRatingController.dispose();
    productReviewsController.dispose();
    productPrepTimeController.dispose();
    productCaloriesController.dispose();
    productTagsController.dispose();
    super.onClose();
  }
}