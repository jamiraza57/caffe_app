class PopularModel {
  String dietName;
  String iconPath;
  String level;
  String duration;
  String calories;
  bool boxIsSelected;

  PopularModel({
    required this.dietName,
    required this.iconPath,
    required this.level,
    required this.duration,
    required this.calories,
    required this.boxIsSelected,
  });

  static List<PopularModel> getPopularDiets() {
    List<PopularModel> populers = [];
    populers.add(
      PopularModel(
        dietName: 'Honey Pancakes',
        iconPath: 'assets/icons/pancakes.svg',
        level: 'Easy',
        duration: '30 mins',
        calories: '180k Cal',
        boxIsSelected: true,
      ),
    );
    populers.add(
      PopularModel(
        dietName: 'Chocolate Pancakes',
        iconPath: 'assets/icons/pancakes.svg',
        level: 'Easy',
        duration: '30 mins',
        calories: '180k Cal',
        boxIsSelected: false,
      ),
    );
    populers.add(
      PopularModel(
        dietName: 'vanilla Pancakes',
        iconPath: 'assets/icons/pancakes.svg',
        level: 'Easy',
        duration: '30 mins',
        calories: '180k Cal',
        boxIsSelected: false,
      ),
    );
    populers.add(
      PopularModel(
        dietName: 'pista Pancakes',
        iconPath: 'assets/icons/pancakes.svg',
        level: 'Easy',
        duration: '30 mins',
        calories: '180k Cal',
        boxIsSelected: false,
      ),
    );

    return populers;
  }
}
