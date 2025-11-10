import 'package:flutter/material.dart';
import 'package:perplexity_clone/theme/colors.dart';

class SideBarButton extends StatelessWidget {
  const SideBarButton({
    super.key,
    required this.isCollapsed, required this.icon, required this.text,
  });

  final bool isCollapsed;
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: isCollapsed 
                        ? MainAxisAlignment.center
                        : MainAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.symmetric(vertical: 14, horizontal: 10),
          child: Icon(
            icon,
            size: 22, 
            color: AppColors.iconGrey,
          ),
        ),
        isCollapsed 
        ? const SizedBox()
        : Text(
          text,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold
          ),
        )
      ],
    );
  }
}