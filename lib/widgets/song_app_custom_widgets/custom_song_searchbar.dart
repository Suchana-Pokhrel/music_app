// import 'package:flutter/material.dart';

// class CustomSongSearchbar extends StatelessWidget {
//   final TextEditingController controller;
//   final GlobalKey<FormState> formKey;
//   final VoidCallback onChanged;
//   const CustomSongSearchbar({
//     super.key,
//     required this.controller,
//     required this.formKey,
//     required this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Form(
//       key: formKey,
//       child: TextFormField(
//         controller: controller,
//         decoration: InputDecoration(
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//           hint: Text('Search Songs'),
//           prefixIcon: Icon(Icons.search),
//         ),
//         onChanged: (value) => onChanged,
//       ),
//     );
//   }
// }
