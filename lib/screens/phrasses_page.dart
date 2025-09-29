import 'package:flutter/material.dart';
import 'package:taku_app/components/phrasses_item.dart';

import '../models/number.dart';

class PhrassesPage extends StatelessWidget {
  const PhrassesPage({super.key});

  final List<ItemModel> PhrassesList = const [
    ItemModel(
        sound: 'sounds/phrases/are_you_coming.wav',
        jpName: 'Ichi',
        enName: 'Grand Father'),
    ItemModel(
        sound: 'sounds/phrases/dont_forget_to_subscribe.wav',
        jpName: 'Ni',
        enName: 'Grand Mother'),
    ItemModel(
        sound: 'sounds/phrases/how_are_you_feeling.wav',
        jpName: 'San',
        enName: 'Father'),
    ItemModel(
        sound: 'sounds/phrases/i_love_anime.wav',
        jpName: 'Go',
        enName: 'Mother'),
    ItemModel(
        sound: 'sounds/phrases/i_love_programming.wav',
        jpName: 'Shi',
        enName: 'Yonger Brother'),
    ItemModel(
        sound: 'sounds/phrases/programming_is_easy.wav',
        jpName: 'Shi',
        enName: 'Yonger Sister'),
    ItemModel(
        sound: 'sounds/family_members/oder brohter.wav',
        jpName: 'Shi',
        enName: 'Older Brother'),
    ItemModel(
        sound: 'sounds/phrases/what_is_your_name.wav',
        jpName: 'Shi',
        enName: 'Older Sister'),
    ItemModel(
        sound: 'soundsphrases/where_are_you_going.wav',
        jpName: 'Shi',
        enName: 'Son'),
    ItemModel(
        sound: 'sounds/phrases/yes_im_coming.wav',
        jpName: 'Shi',
        enName: 'Daughter'),
  ];

  @override
  Widget build(BuildContext context) {
    // Debug: Print all asset paths
    for (var number in PhrassesList) {
      print('Asset path: ${number.image}');
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff46322B),
        iconTheme: const IconThemeData(
          color: Colors.white, // Makes back arrow white
        ),
        title: Text(
          'Phrasses ',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: PhrassesList.length, //زي اللوب عشان تنفذ الكود اللي فيه تكرار
        itemBuilder: (context, num) {
          //listview builder بتعرض اللي هيظهر الاول ع الاسكرين ولما تعمل اسكرول تبدا تنبي الباقي
          return PhrassesItem(
            color: Color(0xff50ADC7),
            item: PhrassesList[num],
          );
        },
      ),
    );
  }
}
