import 'package:flutter/material.dart';
import '../view_models/dashboard_view_model.dart';
import '../widgets/category_card.dart';
import '../widgets/size_type_dropdown.dart';
import '../widgets/size_chip_selector.dart';
import '../widgets/size_details_dialog.dart';
import 'settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final DashboardViewModel _viewModel = DashboardViewModel();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final maxWidth = screenWidth > 600 ? 600.0 : screenWidth;

    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: Colors.grey.shade50,
          appBar: AppBar(
            title: const Text(
              "Shoe Size Selector",
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
            ),
            centerTitle: true,
            backgroundColor: Colors.blue.shade700,
            foregroundColor: Colors.white,
            elevation: 0,
            actions: [
              IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SettingsScreen()),
                  );
                },
              ),
            ],
          ),
          body: Center(
            child: Container(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// 🔹 CATEGORY GRID
                    const Text(
                      "Select Category",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 12),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _viewModel.categories.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 0.95,
                      ),
                      itemBuilder: (context, index) {
                        final item = _viewModel.categories[index];
                        return CategoryCard(
                          category: item,
                          isSelected:
                              _viewModel.selectedCategory == item.title,
                          onTap: () => _viewModel.selectCategory(item.title),
                        );
                      },
                    ),

                    const SizedBox(height: 28),

                    /// 🔹 SIZE TYPE
                    const Text(
                      "Select Size Type",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 10),

                    SizeTypeDropdown(
                      selectedValue: _viewModel.selectedSizeType,
                      items: _viewModel.availableSizeTypes,
                      onChanged: (value) {
                        if (value != null) _viewModel.selectSizeType(value);
                      },
                    ),

                    const SizedBox(height: 28),

                    /// 🔹 SIZE LIST
                    const Text(
                      "Select Size",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 10),

                    SizeChipSelector(
                      sizes: _viewModel.availableSizes,
                      selectedSize: _viewModel.selectedSize,
                      onSelected: _viewModel.selectSize,
                    ),

                    const SizedBox(height: 32),

                    /// 🔹 SUBMIT BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _viewModel.isSubmitEnabled
                            ? () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return SizeDetailsDialog(
                                      data: _viewModel.getComparisonData(),
                                      titleSubtitle:
                                          "${_viewModel.selectedCategory} - ${_viewModel.selectedSize} ${_viewModel.selectedSizeType}",
                                    );
                                  },
                                );
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade700,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Colors.grey.shade300,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Submit",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
