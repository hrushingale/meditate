import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:meditation/main.dart';
import 'package:meditation/model/Boxes.dart';
import 'package:meditation/model/DayCards.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

import '../model/SleepScheduleData.dart';

class HomeScreenCalendar extends StatefulWidget {
  HomeScreenCalendar({Key? key}) : super(key: key);

  @override
  _HomeScreenCalendarState createState() => _HomeScreenCalendarState();
}

class _HomeScreenCalendarState extends State<HomeScreenCalendar> {
  DateTime? initialDate;
  DateTime chosenDate = DateTime.now();
  CalendarFormat calendarFormat = CalendarFormat.week;
  bool weekCal = true;

  DateFormat day = DateFormat('EEEE');
  DateTime today = DateTime.now();

  final calendarDateFormat = DateFormat('MMM yyyy');

  void getDefaultTime() async {
    final timeBox = await Hive.openBox('userDetails');


    generalSleepTime = TimeOfDay(
        hour: timeBox.get('sleepHour'), minute: timeBox.get('sleepMinute'));
    generalWakeUpTime = TimeOfDay(
        hour: timeBox.get('wakeUpHour'), minute: timeBox.get('wakeUpMinute'));
    setState(() {});

  }


  TimeOfDay timeDiff(TimeOfDay one, TimeOfDay two) {
    var minutes = (one.hour * 60 + one.minute) - (two.hour * 60 + two.minute);

    if (minutes < 0) {
      minutes = (24 * 60) + minutes;
    }

    return TimeOfDay(hour: (minutes ~/ 60), minute: minutes % 60);
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("day format:" + day.format(DateTime.now()));
    getDate();
    fetchData(chosenDate);
    getDefaultTime();
    // setList();

  }

  TimeOfDay wakeUpTime = TimeOfDay(hour: 7, minute: 0);
  TimeOfDay sleepTime = TimeOfDay(hour: 23, minute: 0);
  TimeOfDay generalSleepTime = TimeOfDay(hour: 23, minute: 00);
  TimeOfDay generalWakeUpTime = TimeOfDay(hour: 07, minute: 00);

  int state = 0;

  void fetchData(DateTime selectedDay) async {
    final box = await Hive.openBox('userDetails');

      setState(() {
        wakeUpTime = TimeOfDay(
            hour: box.get('wakeUpHour'), minute: box.get('wakeUpMinute'));
        sleepTime = TimeOfDay(
            hour: box.get('sleepHour'), minute: box.get('sleepMinute'));
        state = 1;
      });
      print("wakeup:" + wakeUpTime.toString());
      print("sleep:" + sleepTime.toString());
      addCardsDB(selectedDay);

  }

  Future<void> getDate() async {
    final box = Boxes.getDailyData();

      setState(() {
        initialDate = box.values.first.dateTime;
        print("first date:" + initialDate.toString());
      });

  }

  addCardsDB(DateTime dateTime) async {
    final box = Boxes.getDailyData();
    final cardsCheck = box.values.where((element) =>
        DateTime(element.dateTime.year, element.dateTime.month,
            element.dateTime.day) ==
        DateTime(dateTime.year, dateTime.month, dateTime.day));

    print(cardsCheck);
    final baseCard1 =
        box.values.firstWhere((element) => element.title == "Morning calm");
    print("baseCard1:${baseCard1.title}");
    final baseCard2 = box.values
        .firstWhere((element) => element.title == "Mid-day Meditation");
    print("baseCard2:${baseCard2.title}");
    final baseCard3 =
        box.values.firstWhere((element) => element.title == "Sleep Time");
    print("baseCard3:${baseCard3.title}");

    if (state == 1) {
      if (cardsCheck.isEmpty) {
        addCards(baseCard1, dateTime, wakeUpTime);
        addCards(baseCard2, dateTime,
            TimeOfDay(hour: wakeUpTime.hour + 5, minute: wakeUpTime.minute));
        addCards(baseCard3, dateTime, sleepTime);
      } else {
        final morningCards =
            cardsCheck.where((element) => element.title == "Morning calm");
        final midDayCards =
        cardsCheck.where((element) => element.title == "Mid-day Meditation");
        final sleepCards =
        cardsCheck.where((element) => element.title == "Sleep Time");

        final allCards=List.from(morningCards)..addAll(midDayCards)..addAll(sleepCards);
        if (allCards.isEmpty) {
          addCards(baseCard1, dateTime, wakeUpTime);
          addCards(baseCard2, dateTime,
              TimeOfDay(hour: wakeUpTime.hour + 5, minute: wakeUpTime.minute));
          addCards(baseCard3, dateTime, sleepTime);
        }
      }
    }
  }

  addCards(DayCards element, DateTime dateTime, TimeOfDay timeOfDay) {
    final box = Boxes.getDailyData();

    DayCards dayCards = DayCards()
      ..dateTime = dateTime
      ..title = element.title
      ..image = element.image
      ..time = element.time
      ..tapped = false
      ..timeOfDay = element.timeOfDay
      ..hour = timeOfDay.hour
      ..minutes = timeOfDay.minute
      ..notes = element.notes
      ..url = element.url
      ..startDate = element.startDate
      ..endDate = element.endDate
      ..type = element.type
      ..weekly = element.weekly;

    box.add(dayCards);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(10), bottomLeft: Radius.circular(10)),
        color: HexColor("#DF8D2E"),
      ),
      child: Stack(children: [

        (initialDate!=null)?TableCalendar(
          focusedDay: chosenDate,
          firstDay: initialDate!,
          lastDay: DateTime(2032, 12, 31),
          calendarFormat: calendarFormat,
          onHeaderTapped: (value) {
            setState(() {
              weekCal = !weekCal;
              if (weekCal) {
                calendarFormat = CalendarFormat.week;
              } else {
                calendarFormat = CalendarFormat.month;
              }
              print(weekCal);
            });
          },
          headerStyle: HeaderStyle(
              titleCentered: true,
              formatButtonVisible: false,
              titleTextStyle: GoogleFonts.inter(
                textStyle: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: HexColor("#12121E"),
                ),
              ),
              titleTextFormatter: (date, locale) {
                return calendarDateFormat.format(date);
              },
              leftChevronIcon: Icon(
                CupertinoIcons.left_chevron,
                color: HexColor("#12121E"),
                size: 16,
              ),
              leftChevronPadding: EdgeInsets.only(left: 5),
              rightChevronIcon: Icon(
                CupertinoIcons.right_chevron,
                color: HexColor("#12121E"),
                size: 16,
              ),
              headerPadding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.width*0.01,right: MediaQuery.of(context).size.width*0.45,top: 7,bottom: 7),
              rightChevronPadding: EdgeInsets.only(right: 30)),
          daysOfWeekStyle: DaysOfWeekStyle(
            weekendStyle: GoogleFonts.inter(
                textStyle: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: HexColor("#12121E"),
            )),
            weekdayStyle: GoogleFonts.inter(
                textStyle: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: HexColor("#12121E"),
            )),
          ),
          calendarStyle: CalendarStyle(
            cellMargin: EdgeInsets.all(3),
            disabledTextStyle: GoogleFonts.inter(
                textStyle: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: HexColor("#12121E"),
            )),
            weekendTextStyle: GoogleFonts.inter(
                textStyle: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: HexColor("#12121E"))),
            holidayTextStyle: GoogleFonts.inter(
                textStyle: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: HexColor("#12121E"),
            )),
            selectedDecoration: BoxDecoration(
                shape: BoxShape.circle, color: HexColor("#12121E")),
            selectedTextStyle: GoogleFonts.inter(
                textStyle: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: HexColor("#DF8D2E"))),
            isTodayHighlighted: false,
            outsideTextStyle: GoogleFonts.inter(
                textStyle: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: HexColor("#12121E"),
            )),
            defaultTextStyle: GoogleFonts.inter(
                textStyle: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: HexColor("#12121E"),
            )),
          ),
          onDaySelected: (_selectedDay, _focusedDay) {
            setState(() {
              if(isSameDay(_selectedDay, DateTime.now())){
                chosenDate=DateTime.now();
              }
              else{

                chosenDate = _selectedDay;
              }
            });
            // if (isSameDay(_selectedDay, initialDate)) {
              fetchData(chosenDate);
            // }

            // addCardsDB(_selectedDay);

            dateController.add(chosenDate);

            // setState(() {
            //   // if (isSameDay(DateTime.now(), _selectedDay)) {
            //   //   todayCheck = false;
            //   // }
            //   // todayCheck = true;
            //   // todayPressed = false;
            //   // daySelected = _selectedDay.day.toString();
            //   // print(todayPressed);
            //   chosenDate = _selectedDay;
            //   // if (isSameDay(chosenDate, DateTime.now())) {
            //   //   todayCheck = false;
            //   // }
            //
            //   print("chosen date:" + chosenDate.toString());
            // });
            // addSleepSchedule();
          },
          selectedDayPredicate: (day) => isSameDay(day, chosenDate),
          availableGestures: AvailableGestures.horizontalSwipe,
          pageAnimationEnabled: true,
          rowHeight: MediaQuery.of(context).size.height * 0.05,
        ):CircularProgressIndicator(),
        !isSameDay(chosenDate, DateTime.now())
            ? Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      // todayPressed = true;
                      // todayCheck = false;
                      // selectedDay = DateTime.now();
                      chosenDate = DateTime.now();
                      // chosenDate=selectedDay;
                      // print(todayPressed);
                    });
                    dateController.add(chosenDate);
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12, right: 15, top: 6),
                    child: Container(
                      height: 18,
                      width: 63,
                      decoration: BoxDecoration(
                          color: HexColor("#12121E"),
                          borderRadius: BorderRadius.circular(20)),
                      child: Center(
                          child: Text(
                        "Today",
                        style: GoogleFonts.inter(
                            textStyle: TextStyle(
                                color: HexColor("#DF8D2E"),
                                fontWeight: FontWeight.w600,
                                fontSize: 13)),
                      )),
                    ),
                  ),
                ))
            : Align(
                alignment: Alignment.topRight,
                child: Container(
                  margin: const EdgeInsets.only(right: 10, top: 10),
                  height: 21,
                  width: 70,
                )),
      ]),
    );
  }
}
