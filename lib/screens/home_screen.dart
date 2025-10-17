// ignore_for_file: sort_child_properties_last

import 'package:ecommerceapp/models/catagory_model.dart';
import 'package:ecommerceapp/models/diet_model.dart';
import 'package:ecommerceapp/models/popular_model.dart';
import 'package:ecommerceapp/widgets/custom_heading.dart';
import 'package:ecommerceapp/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// ignore: must_be_immutable
class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CatagoryModel> catagory = [];
  List<DietModel> diets = [];
  List<PopularModel> populars = [];

  void _getCatagories() {
    catagory = CatagoryModel.getCatagories();
  }

  void _getDiets() {
    diets = DietModel.getDiets();
  }

  void _getPopulars() {
    populars = PopularModel.getPopularDiets();
  }

  @override
  void initState() {
    super.initState();
    _getCatagories();
    _getDiets();
  }

  @override
  Widget build(BuildContext context) {
    _getCatagories();
    _getDiets();
    _getPopulars();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Jami'e Caffe",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: Icon(Icons.chevron_left, size: 40, color: Colors.white),
        actions: [
          IconButton(
            icon: Icon(Icons.more_vert, size: 30, color: Colors.white),
            onPressed: () => {},
          ),
        ],
        backgroundColor: Color(0xffF19967),
        elevation: 0.0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextfield(),
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomHeading(heading: 'Catagories'),
                  SizedBox(height: 10),
                  catagoriesCustom(),
                  SizedBox(height: 10),
                  CustomHeading(heading: 'Recommendation\nfor Diet'),
                  SizedBox(height: 10),
                  recommendedDiets(),
                  SizedBox(height: 10),
                  CustomHeading(heading: 'Popular'),
                  Container(
                    margin: EdgeInsets.only(top: 10, left: 20, right: 20),
                    decoration: BoxDecoration(),
                    child: Column(
                      children: [
                        ListView.separated(
                          shrinkWrap: true,
                          itemCount: populars.length,
                          separatorBuilder:
                              (context, index) => SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            return ListTile(
                              leading: Container(
                                height: 20,
                                width: 20,
                                child: SvgPicture.asset(
                                  populars[index].iconPath,
                                ),
                              ),
                              title: Text(populars[index].dietName),
                              subtitle: Row(
                                children: [
                                  Text(populars[index].level),
                                  Text(
                                    ' | ',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                  Text(populars[index].duration),
                                  Text(
                                    ' | ',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                  Text(populars[index].calories),
                                ],
                              ),
                              trailing: Container(
                                padding: EdgeInsets.all(2),
                                child: Icon(Icons.chevron_right),
                                decoration: BoxDecoration(
                                  border: Border.all(),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Container recommendedDiets() {
    return Container(
      height: 240,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(width: 20),
        itemCount: diets.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Container(
            width: 240,
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: diets[index].boxColor.withOpacity(0.3),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  height: 100,
                  width: 100,
                  child: SvgPicture.asset(diets[index].iconPath),
                ),
                Column(
                  children: [
                    CustomHeading(heading: diets[index].dietName),
                    IntrinsicHeight(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(diets[index].level),
                          Text(' | ', style: TextStyle(color: Colors.grey)),
                          Text(diets[index].duration),
                          Text(' | ', style: TextStyle(color: Colors.grey)),
                          Text(diets[index].calories),
                        ],
                      ),
                    ),
                  ],
                ),
                viewButton(index),
              ],
            ),
          );
        },
      ),
    );
  }

  GestureDetector viewButton(int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          diets[index].viewIsSelected = !diets[index].viewIsSelected;
        });
      },
      child: Container(
        height: 45,
        width: 130,
        child: Center(
          child: Text(
            'View',
            style: TextStyle(
              color:
                  diets[index].viewIsSelected
                      ? Colors.white
                      : Color(0xff9dceff),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              diets[index].viewIsSelected
                  ? Color(0xff9dceff)
                  : Colors.transparent,
              diets[index].viewIsSelected
                  ? Color(0xff92a3fd)
                  : Colors.transparent,
            ],
          ),
          borderRadius: BorderRadius.circular(25),
        ),
      ),
    );
  }

  Container catagoriesCustom() {
    return Container(
      height: 100,
      // color: Colors.amber,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(width: 20),
        scrollDirection: Axis.horizontal,
        itemCount: catagory.length,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: catagory[index].boxColor.withOpacity(0.3),
              borderRadius: BorderRadius.circular(15),
            ),
            height: 50,
            width: 90,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: SvgPicture.asset(catagory[index].iconpath),
                ),
                Text(catagory[index].name),
              ],
            ),
          );
        },
      ),
    );
  }
}
