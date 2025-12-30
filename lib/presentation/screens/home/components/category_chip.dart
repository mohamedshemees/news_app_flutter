import 'package:flutter/material.dart';
import 'package:newsapp/presentation/Colors.dart';

class CategoryChip extends StatelessWidget {
  final String category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? BRAND_BLUE_10 : Colors.transparent,
          borderRadius: BorderRadius.circular(56),
          border: Border.all(color: BRAND_BLUE_10, width: 1),
        ),
        child: Text(
          category,
          style: TextStyle(
            fontFamily: "Inter",
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isSelected ? TEXT_PRIMARY : TEXT_SECONDARY,
          ),
        ),
      ),
    );
  }
}
