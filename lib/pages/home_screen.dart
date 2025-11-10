import 'package:flutter/material.dart';
import 'package:perplexity_clone/widgets/side_navbar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          //---side navbar
          SideNavbar(),
          //--main section
          Column(
            children: [
              //---search section
              //--footer
            ],
          )
        ],
      ),
    );
  }
}