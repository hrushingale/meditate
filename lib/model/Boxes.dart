import 'package:hive/hive.dart';
import 'package:meditation/model/DayCards.dart';

import 'SleepScheduleData.dart';

class Boxes{
  static Box<DayCards> getDailyData()=>Hive.box('daycards');
  static Box<SleepScheduleData> getSleepSchedule()=>Hive.box('sleep-schedule-data');
}