import 'package:flutter/material.dart';
import 'package:perplexity_clone/theme/colors.dart';
import 'package:perplexity_clone/widgets/side_barbutton.dart';

class SideNavbar extends StatefulWidget {
  const SideNavbar({super.key});

  @override
  State<SideNavbar> createState() => _SideNavbarState();
}

class _SideNavbarState extends State<SideNavbar> {
  bool isCollapsed = true;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      width: isCollapsed ? 64 : 150,
      color: AppColors.sideNav,
      child: Column(
        children: [
          const SizedBox(height: 16),

          Icon(
            Icons.auto_awesome_mosaic, 
            size: isCollapsed ? 30 : 60,
            color: AppColors.whiteColor,
          ),

          Expanded(
            child: Column(
              crossAxisAlignment: isCollapsed 
                                    ? CrossAxisAlignment.center
                                    : CrossAxisAlignment.start,
              children: [
                
                const SizedBox(height: 24),
            
                SideBarButton(
                  isCollapsed: isCollapsed, 
                  icon: Icons.add,
                  text: 'Home',
                ),
            
                SideBarButton(
                  isCollapsed: isCollapsed, 
                  icon: Icons.search,
                  text: 'Search',
                ),
            
                SideBarButton(
                  isCollapsed: isCollapsed, 
                  icon: Icons.language,
                  text: 'Spaces',
                ),
            
                SideBarButton(
                  isCollapsed: isCollapsed, 
                  icon: Icons.auto_awesome,
                  text: 'Discover',
                ),
            
                SideBarButton(
                  isCollapsed: isCollapsed, 
                  icon: Icons.cloud_outlined,
                  text: 'Libary',
                ),
            
                const Spacer(),            
              ],
            ),
          ),
          GestureDetector(
                  onTap:() {
                    setState(() {
                      isCollapsed = !isCollapsed;
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 14, horizontal: 10),
                    child: Icon(
                       isCollapsed 
                              ? Icons.keyboard_arrow_right 
                              : Icons.keyboard_arrow_left,
                      size: 22,
                      color: AppColors.iconGrey,
                    ),
                  ),
                ),
            
                const SizedBox(height: 16),
        ],
      ),
    );
  }
}

