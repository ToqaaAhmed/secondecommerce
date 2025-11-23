import 'package:flutter/material.dart';

class FormWidget extends StatelessWidget {
  final String label;
  final IconData icon;
  final TextEditingController controller;
  final String? Function(String?) validator;
  const FormWidget({
    super.key,
    required this.label,
    required this.icon,
    required this.controller,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
       validator: validator,
      decoration: InputDecoration(
        label: Text(label),
        prefixIcon: Icon(icon),

      ),
    );
  }
}
