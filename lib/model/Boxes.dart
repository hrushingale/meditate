import 'package:hive/hive.dart';
import 'package:meditation/model/DayCards.dart';

class Boxes{
  static Box<DayCards> getDailyData()=>Hive.box('daycards');
}