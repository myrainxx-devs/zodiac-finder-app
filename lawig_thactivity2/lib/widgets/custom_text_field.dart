import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final TextInputType textInputType;
  final String label;
  final IconData icon;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.textInputType,
    required this.label,
    required this.icon,
    });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 8.0),
      child: TextField(
        controller: controller,
        keyboardType: textInputType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(
                      icon,
                      color: const Color.fromARGB(255, 156, 11, 0),
                      ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10,),
          ),
        ),
      ),
    );
  }
}