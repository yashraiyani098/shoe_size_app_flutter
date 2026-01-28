import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../models/size_repository.dart';

class DashboardViewModel extends ChangeNotifier {
  String _selectedCategory = "Male";
  String _selectedSizeType = "US";
  String _selectedSize = "";

  // Data
  final List<CategoryModel> categories = [
    const CategoryModel(title: "Male", ageGroup: "12+", icon: "👨"),
    const CategoryModel(title: "Female", ageGroup: "12+", icon: "👩"),
    const CategoryModel(title: "Big Kids", ageGroup: "7-12 Yrs", icon: "🧒"),
    const CategoryModel(title: "Little Kids", ageGroup: "4-7 Yrs", icon: "👦"),
    const CategoryModel(title: "Toddlers", ageGroup: "9M - 4 Yrs", icon: "👶"),
    const CategoryModel(title: "Infants", ageGroup: "0-9 Months", icon: "🍼"),
  ];

  // Getters
  String get selectedCategory => _selectedCategory;
  String get selectedSizeType => _selectedSizeType;
  String get selectedSize => _selectedSize;

  List<String> get availableSizeTypes => SizeRepository.sizeTypes;
  
  List<String> get availableSizes {
    return SizeRepository.categorySizeData[_selectedCategory]?[_selectedSizeType] ?? [];
  }

  bool get isSubmitEnabled => _selectedSize.isNotEmpty;

  // Setters / Logic
  void selectCategory(String category) {
    if (_selectedCategory != category) {
      _selectedCategory = category;
      _selectedSize = ""; // Reset size on category change
      notifyListeners();
    }
  }

  void selectSizeType(String sizeType) {
    if (_selectedSizeType != sizeType) {
      _selectedSizeType = sizeType;
      _selectedSize = ""; // Reset size might be safer, or keep if possible, but safely reset is better
      notifyListeners();
    }
  }

  void selectSize(String size) {
    if (_selectedSize != size) {
      _selectedSize = size;
      notifyListeners();
    }
  }

  // Conversion Logic for Dialog
  Map<String, String> getComparisonData() {
    final currentCategoryData = SizeRepository.categorySizeData[_selectedCategory]!;
    int index = currentCategoryData[_selectedSizeType]!.indexOf(_selectedSize);
    
    if (index == -1) return {};

    Map<String, String> result = {};
    for (var key in currentCategoryData.keys) {
      result[key] = currentCategoryData[key]![index];
    }
    return result;
  }
}
