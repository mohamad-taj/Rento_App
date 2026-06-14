import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class Buildfilter extends StatefulWidget {
  final String title;
  final String? value;
  final List<String> items;
  final Function(String?) onchanged;
  const Buildfilter(
      {super.key,
      required this.items,
      required this.onchanged,
      required this.title,
      required this.value});

  @override
  createState() => _Buildfilter();
}

// ignore: camel_case_types
class _Buildfilter extends State<Buildfilter> {
  GlobalKey<FormState>? globalKey;
  @override
  void initState() {
    globalKey = GlobalKey();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10, right: 8),
      padding: EdgeInsets.only(left: 12),
      decoration: BoxDecoration(
          color: Colors.grey.shade300, borderRadius: BorderRadius.circular(40)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton2<String>(
          dropdownStyleData: DropdownStyleData(
              decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: Colors.white,
          )),
          barrierDismissible: true,
          hint: Text(
            widget.title,
            style: TextStyle(color: Colors.black87),
          ),
          value: widget.value,
          items: widget.items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: TextStyle(color: Colors.blueGrey),
              ),
            );
          }).toList(),
          onChanged: widget.onchanged,
          buttonStyleData: const ButtonStyleData(
            height: 50,
            width: 140,
          ),
          menuItemStyleData: const MenuItemStyleData(
            height: 40,
          ),
        ),
      ),
    );
  }
}
