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
import 'screens/HomeScreen.dart';
import 'package:timezone/data/latest.dart' as tz;


Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Hive.initFlutter();
  Hive.registerAdapter(DayCardsAdapter());
  await Hive.openBox<DayCards>('daycards');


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
StreamController<List<DayCards>> dayCardsController=StreamController<List<DayCards>>.broadcast();
StreamController<int> occurrenceController=StreamController<int>.broadcast();
StreamController<int> endsController=StreamController<int>.broadcast();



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
    helpTextStyle: GoogleFonts.inter(
        color: HexColor("#DADADA"),
      fontSize: 16,
      fontWeight: FontWeight.w600
    ),
  dayPeriodTextStyle: GoogleFonts.roboto(
    fontSize: 16,

  ),

  




);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meditation',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        timePickerTheme: timePickerTheme,
        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(foregroundColor: MaterialStateColor.resolveWith((states) => HexColor("#DF8D2E")))
        )



      ),
      initialRoute: OnboardingScreen.route,
      onGenerateRoute: (settings) {
        switch (settings.name) {

          case ImageAttributionScreen.route:
            return MaterialPageRoute(
                builder: (context)=> const ImageAttributionScreen()

            );



          case PreSelectMeditationScreen.route:
            return MaterialPageRoute(
                builder: (context)=>const PreSelectMeditationScreen()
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
              builder: (context) => BottomNav(),
            );

          case SettingsScreen.route:
            return MaterialPageRoute(
                builder: (context)=>const SettingsScreen()
            );

          case MeditationPlaylistScreen.route:
            return MaterialPageRoute(
                builder: (context)=>const MeditationPlaylistScreen()
            );


        }
        return null;
      },
    );
  }
}


