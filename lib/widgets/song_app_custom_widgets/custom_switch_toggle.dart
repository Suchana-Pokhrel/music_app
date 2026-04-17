import 'package:flutter/material.dart';

class CustomSwitchToggle extends StatelessWidget {
  final bool selectedValue;
  final Function(bool) onChanged;
  const CustomSwitchToggle({
    super.key,
    required this.selectedValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Switch(
      activeThumbColor: Colors.white,
      activeTrackColor: Colors.blue,
      inactiveThumbColor: Colors.white,
      splashRadius: 0,
      trackOutlineWidth: WidgetStatePropertyAll(0),
      inactiveTrackColor: const Color.fromARGB(255, 214, 210, 210),
      value: selectedValue,

      onChanged: onChanged,
    );
  }
}
