import 'package:flutter/material.dart';

class AppTopBar extends StatelessWidget {
  const AppTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
        bottom: 14,
      ),

      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.shade300,
            width: 1,
          ),
        ),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          /// LOGO
          Container(
            width: 42,
            height: 42,

            decoration: const BoxDecoration(
              color: Color(0xff0B6B1A),
              shape: BoxShape.circle,
            ),

            child: const Icon(
              Icons.eco,
              color: Colors.white,
              size: 22,
            ),
          ),

          const SizedBox(width: 12),

          /// TEXT
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,

            children: [

              Text(
                'MataSawit',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'serif',
                  height: 1.1,
                ),
              ),

              SizedBox(height: 2),

              Text(
                'Klasifikasi Kematangan',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}