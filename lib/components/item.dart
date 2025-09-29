import 'package:flutter/material.dart';
import 'package:taku_app/components/itemInfo.dart';
import 'package:taku_app/models/number.dart';

class Item extends StatelessWidget {
  const Item({super.key, required this.item, required this.color});

  final ItemModel item;

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: color,
      child: Row(
        children: [
          Container(
            color: Color(0xffFFF6DC),
            child: Image.asset(
              item.image!,
              errorBuilder: (context, error, stackTrace) {
                print('Error loading asset: ${item.image}');
                print('Error: $error');
                return Container(
                  width: 80,
                  height: 80,
                  color: Colors.grey[300],
                  child: Icon(
                    Icons.error,
                    color: Colors.red,
                    size: 40,
                  ),
                );
              },
            ),
          ),
          Expanded(child: ItemInfo(item: item),
          ),
        ],
      ),
    );
  }
}


