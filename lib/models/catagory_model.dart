import 'package:flutter/material.dart';

class CatagoryModel {
  String name;
  String iconpath;
  Color boxColor;

  CatagoryModel({
    required this.name,
    required this.iconpath,
    required this.boxColor,
  });

  static List<CatagoryModel> getCatagories() {
    List<CatagoryModel> catagories = [];
    catagories.add(
      CatagoryModel(
        name: 'Salad',
        iconpath: 'assets/icons/pancakes.svg',
        boxColor: Color(0xff92a3fd),
      ),
    );
    catagories.add(
      CatagoryModel(
        name: 'Cakes',
        iconpath: 'assets/icons/pancakes.svg',
        boxColor: Color(0xffc589f2),
      ),
    );
    catagories.add(
      CatagoryModel(
        name: 'Pie',
        iconpath: 'assets/icons/pancakes.svg',
        boxColor: Color(0xff92a3fd),
      ),
    );
    catagories.add(
      CatagoryModel(
        name: 'Smoothies',
        iconpath: 'assets/icons/pancakes.svg',
        boxColor: Color(0xffc589f2),
      ),
    );
    return catagories;
  }
}
