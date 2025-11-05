import 'package:flutter/material.dart';

class Customwidgetdecoration extends StatelessWidget {
  String label, hint;
  Icon icon;
   Customwidgetdecoration(this.label,this.hint,this.icon,{super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }

  InputDecoration custopmInputDeco() {
    return InputDecoration(
      label: Text(label),
      hintText: hint,
      suffixIcon: icon,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    );
  }
}
