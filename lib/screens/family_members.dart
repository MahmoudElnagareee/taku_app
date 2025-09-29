import 'package:flutter/material.dart';
import 'package:taku_app/components/item.dart';

import '../models/number.dart';

class FamilyMembers extends StatelessWidget {
  const FamilyMembers({super.key});

  final List<ItemModel> numbers = const [
    ItemModel(
        sound: 'sounds/family_members/grand father.wav',
        image: 'assets/images/family_members/family_grandfather.png',
        jpName: 'Ichi',
        enName: 'Grand Father'),
    ItemModel(
        sound: 'sounds/family_members/grand mother.wav',
        image: 'assets/images/family_members/family_grandmother.png',
        jpName: 'Ni',
        enName: 'Grand Mother'),
    ItemModel(
        sound: 'sounds/family_members/father.wav',
        image: 'assets/images/family_members/family_father.png',
        jpName: 'San',
        enName: 'Father'),
    ItemModel(
        sound: 'sounds/family_members/mother.wav',
        image: 'assets/images/family_members/family_mother.png',
        jpName: 'Go',
        enName: 'Mother'),
    ItemModel(
        sound: 'sounds/family_members/younger brohter.wav',
        image: 'assets/images/family_members/family_younger_brother.png',
        jpName: 'Shi',
        enName: 'Yonger Brother'),
    ItemModel(
        sound: 'sounds/family_members/younger sister.wav',
        image: 'assets/images/family_members/family_younger_sister.png',
        jpName: 'Shi',
        enName: 'Yonger Sister'),
    ItemModel(
        sound: 'sounds/family_members/oder brohter.wav',
        image: 'assets/images/family_members/family_older_brother.png',
        jpName: 'Shi',
        enName: 'Older Brother'),
    ItemModel(
        sound: 'sounds/family_members/oder sister.wav',
        image: 'assets/images/family_members/family_older_sister.png',
        jpName: 'Shi',
        enName: 'Older Sister'),
    ItemModel(
        sound: 'sounds/family_members/son.wav',
        image: 'assets/images/family_members/family_son.png',
        jpName: 'Shi',
        enName: 'Son'),
    ItemModel(
        sound: 'sounds/family_members/daughter.wav',
        image: 'assets/images/family_members/family_daughter.png',
        jpName: 'Shi',
        enName: 'Daughter'),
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
            color: Color(0xff558B37),
            item: numbers[num],
          );
        },
      ),
    );
  }
}
