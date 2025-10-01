import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:meditation/model/Boxes.dart';
import 'package:table_calendar/table_calendar.dart';

import '../model/SleepScheduleData.dart';

class SleepScheduleWidget extends StatefulWidget {
  Stream<DateTime> dateStream;
  bool defaultSchedule;

  SleepScheduleWidget(
      {Key? key, required this.dateStream, required this.defaultSchedule})
      : super(key: key);

  @override
  _SleepScheduleWidgetState createState() => _SleepScheduleWidgetState();
}

class _SleepScheduleWidgetState extends State<SleepScheduleWidget> {
  DateTime chosenDate = DateTime.now();

  TimeOfDay wakeUpTime = TimeOfDay(hour: 7, minute: 0);
  TimeOfDay sleepTime = TimeOfDay(hour: 23, minute: 0);
  int state = 0;
  void fetchData() async {
    final box = Boxes.getSleepSchedule();
    final key = "${chosenDate.day}-${chosenDate.month}-${chosenDate.year}";
    SleepScheduleData? sleepScheduleData = box.get(key);



      setState(() {
        wakeUpTime = TimeOfDay(
            hour: sleepScheduleData!.wakeUpHour,
            minute: sleepScheduleData.wakeUpMin);
        sleepTime = TimeOfDay(
            hour: sleepScheduleData.sleepHour,
            minute: sleepScheduleData.sleepMin);
        state = 1;
      });

  }

  Future<void> getDefaultTimings() async {
    final box = await Hive.openBox('userDetails');
    setState(() {
      wakeUpTime = TimeOfDay(
          hour: box.get('wakeUpHour'), minute: box.get('wakeUpMinute'));
      sleepTime =
          TimeOfDay(hour: box.get('sleepHour'), minute: box.get('sleepMinute'));
      state = 1;
    });
  }

  void updateMorningElements() async {
    final box = Boxes.getDailyData();
    final morning =
        box.values.where((element) => element.title == "Morning calm");

    for (var element in morning) {
      element.hour = wakeUpTime.hour;
      element.minutes = wakeUpTime.minute;
      element.save();
    }
  }

  void updateNightElements() async {
    final box = Boxes.getDailyData();
    final night = box.values.where((element) => element.title == "Sleep Time");
    for (var element in night) {
      element.hour = sleepTime.hour;
      element.minutes = sleepTime.minute;
      element.save();
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    fetchData();
    if (widget.defaultSchedule) {
      getDefaultTimings();
    } else {
      widget.dateStream.listen((event) {
        print("sleep schedule stream");

        chosenDate = event;

        fetchData();
        addSleepSchedule();

        // setState(() {});
      });
    }
  }

  void addTimeToDB(String key, int value) async {
    final box = await Hive.openBox('userDetails');
    box.put(key, value);
    // box.close();
  }

  void updateTime() {
    final box = Boxes.getSleepSchedule();
    final key = "${chosenDate.day}-${chosenDate.month}-${chosenDate.year}";

    final SleepScheduleData scheduleData = SleepScheduleData()
      ..dateTime = chosenDate
      ..sleepHour = sleepTime.hour
      ..sleepMin = sleepTime.minute
      ..wakeUpHour = wakeUpTime.hour
      ..wakeUpMin = wakeUpTime.minute
      ..diffHour = timeDiff(wakeUpTime, sleepTime).hour
      ..diffMin = timeDiff(wakeUpTime, sleepTime).minute;

    // SleepScheduleData? tempData=box.get(key);

    box.put(key, scheduleData);
    print("schedule values updated for today");
  }

  TimeOfDay timeDiff(TimeOfDay one, TimeOfDay two) {
    var minutes = (one.hour * 60 + one.minute) - (two.hour * 60 + two.minute);

    if (minutes < 0) {
      minutes = (24 * 60) + minutes;
    }

    return TimeOfDay(hour: (minutes ~/ 60), minute: minutes % 60);
  }

  void addSleepSchedule() async {
    final timeBox = await Hive.openBox('userDetails');


      generalSleepTime = TimeOfDay(
          hour: timeBox.get('sleepHour'), minute: timeBox.get('sleepMinute'));
      generalWakeUpTime = TimeOfDay(
          hour: timeBox.get('wakeUpHour'), minute: timeBox.get('wakeUpMinute'));

      print("fetch sleep time:" + generalSleepTime.toString());
      print("fetch wake up time:" + generalWakeUpTime.toString());

      final box = Boxes.getSleepSchedule();
      final key = "${chosenDate.day}-${chosenDate.month}-${chosenDate.year}";

      final SleepScheduleData scheduleData = SleepScheduleData()
        ..dateTime = chosenDate
        ..sleepHour = generalSleepTime.hour
        ..sleepMin = generalSleepTime.minute
        ..wakeUpHour = generalWakeUpTime.hour
        ..wakeUpMin = generalWakeUpTime.minute
        ..diffHour = timeDiff(
                TimeOfDay(
                    hour: generalWakeUpTime.hour,
                    minute: generalWakeUpTime.minute),
                TimeOfDay(
                    hour: generalSleepTime.hour,
                    minute: generalSleepTime.minute))
            .hour
        ..diffMin = timeDiff(
                TimeOfDay(
                    hour: generalWakeUpTime.hour,
                    minute: generalWakeUpTime.minute),
                TimeOfDay(
                    hour: generalSleepTime.hour,
                    minute: generalSleepTime.minute))
            .minute;

      if (box.containsKey(key)) {
        print("present");

        SleepScheduleData? tempData = box.get(key);

        if (tempData!.dateTime.isAfter(DateTime.now())) {
          box.put(key, scheduleData);
        } else {
          print("this is before today's data");
        }
      } else {
        box.put(key, scheduleData);

        print("new entry added");
      }
      getTimings();

  }

  TimeOfDay generalSleepTime = TimeOfDay(hour: 23, minute: 00);
  TimeOfDay generalWakeUpTime = TimeOfDay(hour: 07, minute: 00);
  void getTimings() {
    final box = Boxes.getSleepSchedule();
    final key = "${chosenDate.day}-${chosenDate.month}-${chosenDate.year}";
    SleepScheduleData? sleepScheduleData = box.get(key);

    setWakeUpTime(TimeOfDay(
        hour: sleepScheduleData!.wakeUpHour,
        minute: sleepScheduleData.wakeUpMin));
    setSleepTime(TimeOfDay(
        hour: sleepScheduleData.sleepHour, minute: sleepScheduleData.sleepMin));

    setState(() {});
  }

  void setSleepTime(TimeOfDay time) {
    sleepTime = time;
  }

  void setWakeUpTime(TimeOfDay time) {
    wakeUpTime = time;
  }

  @override
  Widget build(BuildContext context) {
    return (state == 1)
        ? Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: HexColor("#191927"),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: HexColor("#DF8D2E")),
                color: Colors.white.withOpacity(0.1),
                // boxShadow: const [
                //   BoxShadow(
                //
                //     blurRadius: 10,
                //   ),
                // ],
              ),
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.defaultSchedule?"Default Sleep schedule":"Sleep Schedule",
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        color: HexColor("#DADADA")),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                          onTap: () async {
                            TimeOfDay? newTime = await showTimePicker(
                                context: context, initialTime: wakeUpTime,
                            helpText: widget.defaultSchedule?"Default Wake Up Time":"Wake Up Time"

                            );

                            if (newTime == null) {
                              return;
                            } else {
                              setState(() {
                                wakeUpTime = newTime;
                                if (widget.defaultSchedule == false) {
                                  updateTime();
                                } else {
                                  addTimeToDB('wakeUpHour', wakeUpTime.hour);

                                  addTimeToDB(
                                      'wakeUpMinute', wakeUpTime.minute);
                                }
                              });
                              // addTimeToDB('wakeUpHour', wakeUpTime.hour);
                              // addTimeToDB('wakeUpMinute', wakeUpTime.minute);
                              updateMorningElements();
                              // fetchData();
                            }
                          },
                          child: timeBlock(wakeUpTime,
                              "images/sleep_schedule/wb_twighlight.svg")),
                      GestureDetector(
                          onTap: () async {
                            TimeOfDay? newTime = await showTimePicker(
                                context: context, initialTime: sleepTime,
                                helpText: widget.defaultSchedule?"Default Sleep Time":"Sleep Time"

                            );

                            if (newTime == null) {
                              return;
                            } else {
                              setState(() {
                                sleepTime = newTime;
                                if (widget.defaultSchedule == false) {
                                  updateTime();
                                } else {
                                  addTimeToDB('sleepHour', sleepTime.hour);

                                  addTimeToDB('sleepMinute', sleepTime.minute);
                                }
                              });

                              // addTimeToDB('sleepHour', sleepTime.hour);
                              // addTimeToDB('sleepMinute', sleepTime.minute);
                              updateNightElements();
                              // fetchData();

                            }
                          },
                          child: timeBlock(
                              sleepTime, "images/sleep_schedule/hotel.svg"))
                    ],
                  )
                ],
              ),
            ),
          )
        : CircularProgressIndicator();
  }

  Widget timeBlock(TimeOfDay time, String img) => Row(
        children: [
          SvgPicture.asset(img),
          const SizedBox(
            width: 10,
          ),
          Text(
            MaterialLocalizations.of(context).formatTimeOfDay(time),
            textHeightBehavior: TextHeightBehavior(),
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              height: 2,
              shadows: [
                Shadow(color: HexColor("#DADADA"), offset: Offset(0, -5))
              ],
              color: Colors.transparent,
              decorationThickness: 3,
              decoration: TextDecoration.underline,
              decorationColor: HexColor("#DF8D2E"),
            ),
          ),
        ],
      );
}
