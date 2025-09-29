import 'package:flutter/material.dart';
import 'package:taku_app/screens/colors_screen.dart';
import 'package:taku_app/screens/family_members.dart';
import 'package:taku_app/screens/numbers_page.dart';
import 'package:taku_app/screens/phrasses_page.dart';
import '../components/category_item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff46322B),
        title: Text(
          'Toku',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: Column(
        children: [
          Category(
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (BuildContext context) {
                return NumbersPage();
              }));
            },
            text: 'Numbers',
            color: Color(0xffEF9235),
          ),
          Category(
            onTap: (){
              Navigator.push(context,
                  MaterialPageRoute(builder: (BuildContext context) {
                return FamilyMembers();
              }));
            },
            text: 'Family Numbers',
            color: Color(0xff558B37),
          ),
          Category(
            onTap: (){
              Navigator.push(context,
                  MaterialPageRoute(builder: (BuildContext context) {
                return ColorsScreen();
              }));
            },
            text: 'Colors',
            color: Color(0xff7D40A2),
          ),
          Category(
            onTap: (){
              Navigator.push(context,
                  MaterialPageRoute(builder: (BuildContext context) {
                return PhrassesPage();
              }));
            },
            text: 'Phrases',
            color: Color(0xff50ADC7),
          ),
        ],
      ),
    );
  }
}
