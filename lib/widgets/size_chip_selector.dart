import 'package:flutter/material.dart';

class SizeChipSelector extends StatelessWidget {
  final List<String> sizes;
  final String selectedSize;
  final ValueChanged<String> onSelected;

  const SizeChipSelector({
    super.key,
    required this.sizes,
    required this.selectedSize,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: sizes
          .map(
            (size) => ChoiceChip(
              label: Text(
                size,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              selected: selectedSize == size,
              onSelected: (_) => onSelected(size),
              selectedColor: Colors.blue.shade600,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: selectedSize == size ? Colors.white : Colors.black87,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(
                  color: selectedSize == size
                      ? Colors.blue.shade600
                      : Colors.grey.shade300,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
