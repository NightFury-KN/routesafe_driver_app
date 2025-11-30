import 'package:flutter/material.dart';

class QuickActionButton extends StatelessWidget {
  const QuickActionButton({
    super.key,
    required this.imageicon,
    required this.buttonName,
  });
  final String imageicon;
  final String buttonName;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [BoxShadow(
          color: Colors.black.withOpacity(0.12),
          blurRadius: 10,
          offset: const Offset(0, 3)
        )]
        
      ),
      padding: EdgeInsets.all(15),
      child: SizedBox(
  width: 110,
  height: 110,
  child: FilledButton(
    
    style: ButtonStyle(
      backgroundColor: WidgetStateProperty.all(const Color(0xFFFFF5E3)),
      
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    onPressed: () {},
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(imageicon),
        const SizedBox(height: 2),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            buttonName,
            style: const TextStyle(color: Colors.black, fontSize: 10),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    ),
  ),
)

    );
  }
}
