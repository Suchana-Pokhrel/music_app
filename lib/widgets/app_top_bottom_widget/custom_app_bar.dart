import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String text;
  final Widget containerWidget;
  const CustomAppBar({
    super.key,
    required this.text,
    required this.containerWidget,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 100,
      title: Text(text, style: TextStyle(color: Colors.white)),
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color.fromARGB(255, 48, 40, 196), Colors.purple],
          ),
        ),
      ),
      actions: [containerWidget],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(100);
}
