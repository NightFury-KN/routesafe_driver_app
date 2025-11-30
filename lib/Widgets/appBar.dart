import 'package:flutter/material.dart';

class Appbarwidget extends StatelessWidget implements PreferredSizeWidget {
  const Appbarwidget({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final double top = MediaQuery.of(context).padding.top;
    final double barHeight = top + 70; // total height of the custom bar

    return Container(
      height: barHeight,
      padding: EdgeInsets.only(top: top),
      color: const Color(0xFFFFF1CC),

      child: Stack(
        alignment: Alignment.center,
        children: [
          // LEFT — Logo
          Positioned(
            left: 16,
            top: 0,
            bottom: 0,
            child: SizedBox(
              height: 80,
              width: 80, // control how much space the logo takes
              child: Image.asset(
                'assets/Logo/logodrv.png',
                fit: BoxFit.contain,
              ),
            ),
          ),

          // CENTER — Title (always centered)
          Center(
            child: Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // RIGHT — Profile icon in circle
          Positioned(
            right: 16,
            top: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Color(0xFFE5E5E5),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.person),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70);
}
