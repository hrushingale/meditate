import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/screens/ImageAttributionScreen.dart';
import 'package:meditation/widgets/settings_row.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../main.dart';
import '../widgets/sleep_schedule.dart';

class SettingsScreen extends StatefulWidget {
  static const route="/settingsscreen";
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  bool toggle=false;
  Future<void> _launchInBrowser(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }
  Future<void> launchEmail() async {
    final Uri params=Uri(
        scheme: 'mailto',
        path: 'support@tokntech.com',
        queryParameters: {
          'subject':'Query',
          'body':'Hi!'
        }
    );
    if(await canLaunchUrl(params)){
      await launchUrl(params);
    }
    else{
      print('Email launch failed');
    }

  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: HexColor("#191927"),
        body: Padding(
          padding: const EdgeInsets.all(25.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Settings",
                  style: GoogleFonts.rubik(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.white
                  ),
                ),
                SizedBox(height: 10,),
                Container(
                  height: MediaQuery.of(context).size.height*0.15,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: HexColor("#12121E"),
                  ),

                  child: Row(


                    children: [

                      Padding(
                        padding: const EdgeInsets.only(left: 15,right: 30),
                        child: SvgPicture.asset("images/app_icon.svg",width: MediaQuery.of(context).size.height*0.1,height: MediaQuery.of(context).size.height*0.1,fit: BoxFit.fitWidth),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(

                            "Meditate",
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                                color: Colors.white
                            ),
                          ),
                          SizedBox(height: 20,),
                          Text(

                            "Recharge  |  Focus  |  Relax",
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 9,
                                color: Colors.white
                            ),
                          ),
                        ],
                      )


                    ],
                  ),
                ),
                SizedBox(height: 20,),
                SleepScheduleWidget(dateStream: dateController.stream, defaultSchedule: true,),
                SizedBox(height: 10,),
                // Stack(
                //   alignment: Alignment.centerRight,
                //   children:[
                //     SettingsRow(
                //       text: 'Notification',
                //       icon: 'images/settings/bell.svg',
                //     ),
                //     Switch(
                //         value: toggle,
                //         focusColor: HexColor("#DF8D2E"),
                //         activeColor: HexColor("#DF8D2E"),
                //         onChanged: (value){
                //       setState(() {
                //         toggle=!toggle;
                //       });
                //     })
                //   ] ,
                // ),
                GestureDetector(
                  onTap: (){
                    _launchInBrowser(Uri(scheme:'https',host: 'play.google.com',path: "/store/apps/details",query: "id=com.example.meditation"));

                  },
                  child: SettingsRow(
                    text: 'Rate app',
                    icon: 'images/settings/rate.svg',
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    launchEmail();
                  },
                  child: SettingsRow(
                    text: 'Feedback',
                    icon: 'images/settings/feedback.svg',
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    Share.share('App Link: http://play.google.com/store/apps/details?id=com.example.meditation' );

                  },
                  child: SettingsRow(
                    text: 'Share app',
                    icon: 'images/settings/share.svg',
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    Navigator.pushNamed(context, ImageAttributionScreen.route);
                  },
                  child: SettingsRow(
                    text: 'Image attribution',
                    icon: 'images/settings/image_attr.svg',
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    _launchInBrowser(Uri(scheme:'https',host: 'www.tokntech.com',path: '/privacy-policy'));

                  },
                  child: SettingsRow(
                    text: 'Privacy policy',
                    icon: 'images/settings/privacy_policy.svg',
                  ),
                ),
                SizedBox(height: 100,)
              ],

            ),
          ),
        ),

      ),
    );
  }
}
