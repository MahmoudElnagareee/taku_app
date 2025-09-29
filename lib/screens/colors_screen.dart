import 'package:flutter/material.dart';
import 'package:taku_app/components/item.dart';

import '../models/number.dart';

class ColorsScreen extends StatelessWidget {
  const ColorsScreen({super.key});

  final List<ItemModel> numbers = const [
    ItemModel(
        sound: 'sounds/colors/black.wav',
        image: 'assets/images/colors/color_black.png',
        jpName: 'Ichi',
        enName: 'Black'),
    ItemModel(
        sound: 'sounds/colors/brown.wav',
        image: 'assets/images/colors/color_brown.png',
        jpName: 'Ichi',
        enName: 'Brown'),
    ItemModel(
        sound: 'sounds/colors/dusty yellow.wav',
        image: 'assets/images/colors/color_dusty_yellow.png',
        jpName: 'Ichi',
        enName: 'Dusty Yellow'),
    ItemModel(
        sound: 'sounds/colors/gray.wav',
        image: 'assets/images/colors/color_gray.png',
        jpName: 'Ichi',
        enName: 'Gray'),
    ItemModel(
        sound: 'sounds/colors/green.wav',
        image: 'assets/images/colors/color_green.png',
        jpName: 'Ichi',
        enName: 'Green'),
    ItemModel(
        sound: 'sounds/colors/red.wav',
        image: 'assets/images/colors/color_red.png',
        jpName: 'Ichi',
        enName: 'Red'),
    ItemModel(
        sound: 'sounds/colors/white.wav',
        image: 'assets/images/colors/color_white.png',
        jpName: 'Ichi',
        enName: 'White'),
    ItemModel(
        sound: 'sounds/colors/yellow.wav',
        image: 'assets/images/colors/yellow.png',
        jpName: 'Ichi',
        enName: 'Yellow'),
  ];

  @override
  Widget build(BuildContext context) {
    // Debug: Print all asset paths
    for (var number in numbers) {
      print('Asset path: ${number.image}');
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff46322B),
        iconTheme: const IconThemeData(
          color: Colors.white, // Makes back arrow white
        ),
        title: Text(
          'Family Members',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: numbers.length, //زي اللوب عشان تنفذ الكود اللي فيه تكرار
        itemBuilder: (context, num) {
          //listview builder بتعرض اللي هيظهر الاول ع الاسكرين ولما تعمل اسكرول تبدا تنبي الباقي
          return Item(
            color: Color(0xff7D40A2),
            item: numbers[num],
          );
        },
      ),
    );
  }
}
