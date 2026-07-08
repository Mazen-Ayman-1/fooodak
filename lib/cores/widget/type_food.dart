import 'package:flutter/material.dart';
import 'package:fooodak/cores/style/colors.dart';

import 'package:fooodak/cores/style/text_style.dart';

class TypeFood extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  const TypeFood({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        height: 40,
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: isSelected ? ColorsApp.mainColor : Colors.grey[200],
        ),
        child: Center(
          child: Text(
            title,
            style: isSelected
                ? AppTextStyles.font14BoldWhite
                : AppTextStyles.font14BoldWhite.copyWith(color: Colors.grey),
          ),
        ),
      ),
    );
  }
}
