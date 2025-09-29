
import 'package:flutter/material.dart';
import 'package:taku_app/components/itemInfo.dart';
import 'package:taku_app/models/number.dart';

class PhrassesItem extends StatelessWidget {
  const PhrassesItem({super.key, required this.item, required this.color});

  final ItemModel item;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: color,
      child: ItemInfo(item: item),
    );
  }
}
