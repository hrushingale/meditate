import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:meditation/model/DayCards.dart';
import 'package:meditation/screens/ImageAttributionScreen.dart';
import 'package:meditation/screens/MeditationPlaylistScreen.dart';
import 'package:meditation/screens/OnboardingScreen.dart';
import 'package:meditation/screens/PreSelectMeditationScreen.dart';
import 'package:meditation/screens/SettingsScreen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:meditation/screens/WakeUpScreen.dart';
import 'firebase_options.dart';
import 'BottomNav.dart';
import 'model/SleepScheduleData.dart';
import 'screens/HomeScreen.dart';
import 'package:timezone/data/latest.dart' as tz;


Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Hive.initFlutter();
  Hive.registerAdapter(DayCardsAdapter());
  Hive.registerAdapter(SleepScheduleDataAdapter());

  await Hive.openBox<DayCards>('daycards');
  await Hive.openBox<SleepScheduleData>('sleep-schedule-data');


  await JustAudioBackground.init(

    androidNotificationChannelId: 'com.ryanheise.bg_demo.channel.audio',
    androidNotificationChannelName: 'Audio playback',

    androidNotificationOngoing: true,

  );
  await Future.delayed(Duration(milliseconds: 2000));
  tz.initializeTimeZones();

  // FirebaseCrashlytics.instance.crash();

  runApp(MyApp());

}




StreamController<int> durationController=StreamController<int>.broadcast();
StreamController<DateTime> dateController=StreamController<DateTime>.broadcast();
StreamController<int> planController=StreamController<int>.broadcast();
StreamController<DateTime> endDateController=StreamController<DateTime>.broadcast();
StreamController<List<String>> weeklyListController=StreamController<List<String>>.broadcast();
StreamController<int> imageLoadController=StreamController<int>.broadcast();
StreamController<int> occurrenceController=StreamController<int>.broadcast();
StreamController<int> endsController=StreamController<int>.broadcast();

StreamController<int> refreshController=StreamController<int>.broadcast();

StreamController<List<DayCards>> dayCardsController=StreamController<List<DayCards>>.broadcast();


class MyApp extends StatelessWidget {
  MyApp({Key? key}) : super(key: key);

  DayCards dayCards=DayCards()
  ..timeOfDay=""
  ..time=0
  ..minutes=0
  ..hour=0
  ..title=""
  ..dateTime=DateTime.now()
  ..image=""
  ..url=""
  ..notes=""
  ..tapped=false
    ..startDate=DateTime.now()
    ..endDate=DateTime(2030,12,31)
    ..type="daily"
    ..weekly=[];

final timePickerTheme= TimePickerThemeData(

    backgroundColor: HexColor("#191927"),
    dialHandColor: HexColor("#DF8D2E"),
    dialBackgroundColor: HexColor("#4F4F4F"),
    dialTextColor: HexColor("#DADADA"),
    hourMinuteColor: Colors.transparent,
    hourMinuteTextColor: MaterialStateColor.resolveWith((states) => states.contains(MaterialState.selected)?HexColor("#DF8D2E"):HexColor("#DADADA")),
    dayPeriodBorderSide: BorderSide(color: Colors.transparent),
    dayPeriodColor: Colors.transparent,
    dayPeriodTextColor: MaterialStateColor.resolveWith((states) => states.contains(MaterialState.selected)?HexColor("#DF8D2E"):HexColor("#DADADA")),
    entryModeIconColor: HexColor("#DADADA"),
    hourMinuteTextStyle: TextStyle(
        color: Colors.white
    ),
    inputDecorationTheme: InputDecorationTheme(
      helperStyle: TextStyle(
        color: Colors.white
      ),
      floatingLabelStyle: TextStyle(
          color: Colors.white
      ),
      labelStyle: TextStyle(
          color: Colors.white
      ),
      hintStyle: TextStyle(
          color: Colors.white
      ),


    ),
    helpTextStyle: GoogleFonts.inter(
        color: HexColor("#DADADA"),
      fontSize: 16,
      fontWeight: FontWeight.w600
    ),







);
  final theme = ThemeData.light().copyWith(

      timePickerTheme: TimePickerThemeData(
        helpTextStyle: GoogleFonts.inter(
          fontSize: 20
        ),
          backgroundColor: HexColor("#191927"),
          dayPeriodBorderSide: BorderSide(color: Colors.transparent),
          dayPeriodTextColor: MaterialStateColor.resolveWith((states) =>
          states.contains(MaterialState.selected)
              ? HexColor("#DF8D2E")
              : HexColor("#DADADA")),
          dayPeriodColor: Colors.transparent,
          hourMinuteColor: Colors.transparent,

          hourMinuteTextColor: MaterialStateColor.resolveWith((states) =>
          states.contains(MaterialState.selected)
              ? HexColor("#DF8D2E")
              : HexColor("#DADADA")),
          dialHandColor: HexColor("#DF8D2E"),
          dialBackgroundColor: HexColor("#4F4F4F"),
          dialTextColor: MaterialStateColor.resolveWith((states) =>
          states.contains(MaterialState.selected)
              ? HexColor("#474747")
              : HexColor("#DADADA")),
          entryModeIconColor: HexColor("#DF8D2E")
      ),

      textTheme: TextTheme(
        overline: TextStyle(
          color: HexColor("#DADADA"),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            // backgroundColor: MaterialStateColor.resolveWith((states) => Colors.black),
            foregroundColor: MaterialStateColor.resolveWith((states) => HexColor("#DF8D2E")),
          )));

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meditation',
      theme: theme,
      // theme: ThemeData(
      //   timePickerTheme: timePickerTheme
      // ),
      initialRoute: OnboardingScreen.route,
      onGenerateRoute: (settings) {
        switch (settings.name) {

          case ImageAttributionScreen.route:
            return MaterialPageRoute(
                builder: (context)=> const ImageAttributionScreen()

            );



          case PreSelectMeditationScreen.route:
            return MaterialPageRoute(
                builder: (context)=>PreSelectMeditationScreen(type: 'one-off',)
            );

          case TimeScreen.route:
            return MaterialPageRoute(builder: (context)=>const TimeScreen());



          case OnboardingScreen.route:
            return MaterialPageRoute(
              builder: (context)=>const OnboardingScreen()
            );

          case HomeScreen.route:
            return MaterialPageRoute(
              builder: (context) => HomeScreen(),
            );


          case BottomNav.route:
            return MaterialPageRoute(
              builder: (context) => BottomNav(dateStream: dateController.stream,),
            );

          case SettingsScreen.route:
            return MaterialPageRoute(
                builder: (context)=>const SettingsScreen()
            );

          case MeditationPlaylistScreen.route:
            return MaterialPageRoute(
                builder: (context)=>MeditationPlaylistScreen(refreshStream: refreshController.stream,)
            );


        }
        return null;
      },
    );
  }
}


