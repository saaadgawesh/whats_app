import 'package:flutter/material.dart';
import 'package:whats_app/feature/model/categorymodel.dart';

class Defaultdropdownbutton extends StatefulWidget {
  const Defaultdropdownbutton({super.key, required this.oncategoryselected});
  final void Function(String?) oncategoryselected;

  @override
  State<Defaultdropdownbutton> createState() => _DefaultdropdownbuttonState();
}

class _DefaultdropdownbuttonState extends State<Defaultdropdownbutton> {
  @override
  Widget build(BuildContext context) {
    String? selectedcategoryid;
    return DropdownButtonFormField(
      hint: Text('select any category'),
      validator: (value) {
        if (value == null) {
          return 'category must be required';
        }
        return null;
      },
      value: selectedcategoryid,
      items:
          Categorymodel.categories
              .map(
                (category) => DropdownMenuItem(
                  value: category.id,
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/${category.imagename}.png",
                        height: 32,
                      ),
                      Text(category.name),
                    ],
                  ),
                ),
              )
              .toList(),

      onChanged: (value) {
        selectedcategoryid = value;
        widget.oncategoryselected(selectedcategoryid);
        setState(() {});
      },
    );
  }
}
