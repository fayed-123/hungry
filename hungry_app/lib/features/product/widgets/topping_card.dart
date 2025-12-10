import 'package:flutter/material.dart';
import 'package:hungry_app/core/constants/app_color.dart';

class ToppingCard extends StatelessWidget {
  final String name;
  final String image;
  final VoidCallback onAdd;

  const ToppingCard({
    Key? key,
    required this.name,
    required this.image,
    required this.onAdd,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
    
        Container(
          width: 130,
          height: 150,
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color:AppColors.primary,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: onAdd,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.red,
                        ),
                        child: const Icon(Icons.add, 
                        color: Colors.white, size: 14),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // الكونتينر الأبيض اللي فوق الكارت
        Positioned(
          top: 8, // خلي الصورة طالعة من فوق
          left: 8,
          right: 8,
          child: Container(
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
                top: Radius.circular(16),
              ),
            ),
            padding: const EdgeInsets.all(8),
            child: Image.asset(
              image,
              width: 100,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    );
  }
}
