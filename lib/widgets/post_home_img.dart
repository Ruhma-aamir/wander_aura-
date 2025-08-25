import 'package:flutter/material.dart';
import 'package:wander_aura/widgets/post_appbar.dart';
import 'package:wander_aura/widgets/p_bottombar.dart';

class P_home extends StatelessWidget {
  final String image;
  final String title;
  final String description;

  P_home({
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
          opacity: 0.7,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(90.0),
          child: PostAppBar(),
        ),
        bottomNavigationBar: PBottomBar(
          title: title,
          description: description,
        ),
      ),
    );
  }
}
