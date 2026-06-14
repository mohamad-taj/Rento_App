import 'package:flutter/material.dart';

class Listtile extends StatelessWidget {
  final Icon icon;
  final String text;

  final void Function()? onTap;
  const Listtile(
      {super.key, required this.icon, required this.text, required this.onTap});

//class _Buttom extends State<Buttom> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      hoverColor: Colors.grey[3000],
      splashColor: Colors.grey,
      title: Text(text),
      trailing: icon,
      onTap: onTap,
    );
  }
}
