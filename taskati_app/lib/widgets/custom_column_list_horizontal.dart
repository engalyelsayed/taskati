// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class CustomColumnListHorizontal extends StatefulWidget {
  String monthe;
  String day;
  String date;
   CustomColumnListHorizontal({super.key,required this.date,
   required this.day,required this.monthe});

  @override
  State<CustomColumnListHorizontal> createState() => _CustomColumnListHorizontalState();
}

class _CustomColumnListHorizontalState extends State<CustomColumnListHorizontal> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(widget.monthe),
         SizedBox(height: 10),
         Text(widget.day),
         SizedBox(height: 10) 

      ],
    );
  }
}