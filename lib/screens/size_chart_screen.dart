import 'package:flutter/material.dart';
import '../models/size_repository.dart';

class SizeChartScreen extends StatelessWidget {
  const SizeChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Keys for the TabBar
    final categories = SizeRepository.categorySizeData.keys.toList();

    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Size Chart"),
          backgroundColor: Colors.blue.shade700,
          foregroundColor: Colors.white,
          bottom: TabBar(
             isScrollable: true,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: categories.map((c) => Tab(text: c)).toList(),
          ),
        ),
        body: TabBarView(
          children: categories.map((category) {
            final data = SizeRepository.categorySizeData[category]!;
            final sizeTypes = ["US", "UK", "EU", "CM", "INCH"];
            
            // Assuming all lists in a category have the same length (which they should)
            final int rowCount = data["US"]?.length ?? 0;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      headingTextStyle: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade800,
                      ),
                      columns: sizeTypes
                          .map((type) => DataColumn(
                                label: Text(type),
                              ))
                          .toList(),
                      rows: List.generate(rowCount, (index) {
                        return DataRow(
                          cells: sizeTypes.map((type) {
                            return DataCell(
                                Text(data[type]![index], style: const TextStyle(fontWeight: FontWeight.w500)));
                          }).toList(),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
