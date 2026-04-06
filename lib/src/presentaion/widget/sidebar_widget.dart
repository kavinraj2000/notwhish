import 'package:flutter/material.dart';
import 'package:notewish/src/core/constants/constants.dart';

class Sidebar extends StatelessWidget {
  final VoidCallback onAdd;
  const Sidebar({super.key, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        children: [
          GestureDetector(
            onTap: onAdd,
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: Color(0xFF111111),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 22),
            ),
          ),
          const SizedBox(height: 32),

          ...List.generate(Constants.COLOR.SIDEBARDOTCOLORS.length, (i) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: Constants.COLOR.SIDEBARDOTCOLORS[i],
                  shape: BoxShape.circle,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
