import 'package:hive/hive.dart';

part 'DayCards.g.dart';

@HiveType(typeId: 0)
class DayCards extends HiveObject{

  @HiveField(0)
  late DateTime dateTime;

  @HiveField(1)
  late String title;

  @HiveField(2)
  late String image;

  @HiveField(3)
  late int time;

  @HiveField(4)
  late String notes;

  @HiveField(5)
  late bool tapped;

  @HiveField(6)
  late String timeOfDay;

  @HiveField(7)
  late int hour;

  @HiveField(8)
  late int minutes;

  @HiveField(9)
  late String url;

  @HiveField(10)
  late DateTime startDate;

  @HiveField(11)
  late DateTime endDate;

  @HiveField(12)
  late String type;

  @HiveField(13)
  late List<String> weekly;

  @HiveField(14)
  bool fav=false;

}