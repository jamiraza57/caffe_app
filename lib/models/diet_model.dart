import 'package:flutter/material.dart';

class DietModel {
  String dietName;
  String iconPath;
  String level;
  String duration;
  String calories;
  Color boxColor;
  bool viewIsSelected;

  DietModel({
    required this.dietName,
    required this.boxColor,
    required this.iconPath,
    required this.level,
    required this.duration,
    required this.calories,
    required this.viewIsSelected,
  });

  static List<DietModel> getDiets() {
    List<DietModel> diets = [];
    diets.add(
      DietModel(
        dietName: 'Honey Pancakes',
        boxColor: Color(0xff92a3fd),
        iconPath: 'assets/icons/pancakes.svg',
        level: 'Easy',
        duration: '30 mins',
        calories: '180k Cal',
        viewIsSelected: true,
      ),
    );
    diets.add(
      DietModel(
        dietName: 'Honey Pancakes',
        boxColor: Color(0xffc589f2),
        iconPath: 'assets/icons/pancakes.svg',
        level: 'Easy',
        duration: '30 mins',
        calories: '180k Cal',
        viewIsSelected: false,
      ),
    );
    diets.add(
      DietModel(
        dietName: 'Honey Pancakes',
        boxColor: Color(0xff92a3fd),
        iconPath: 'assets/icons/pancakes.svg',
        level: 'Easy',
        duration: '30 mins',
        calories: '180k Cal',
        viewIsSelected: false,
      ),
    );
    diets.add(
      DietModel(
        dietName: 'Honey Pancakes',
        boxColor: Color(0xffc589f2),
        iconPath: 'assets/icons/pancakes.svg',
        level: 'Easy',
        duration: '30 mins',
        calories: '180k Cal',
        viewIsSelected: false,
      ),
    );

    return diets;
  }
}
