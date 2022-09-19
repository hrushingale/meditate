import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/screens/ImageAttributionScreen.dart';
import 'package:meditation/widgets/settings_row.dart';
import 'package:url_launcher/url_launcher.dart';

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
  Future<void> _launchEmail() async {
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
              Stack(
                alignment: Alignment.centerRight,
                children:[
                  SettingsRow(
                    text: 'Notification',
                    icon: 'images/settings/bell.svg',
                  ),
                  Switch(
                      value: toggle,
                      focusColor: HexColor("#DF8D2E"),
                      activeColor: HexColor("#DF8D2E"),
                      onChanged: (value){
                    setState(() {
                      toggle=!toggle;
                    });
                  })
                ] ,
              ),
              SettingsRow(
                text: 'Rate app',
                icon: 'images/settings/rate.svg',
              ),
              GestureDetector(
                onTap: (){
                  _launchEmail();
                },
                child: SettingsRow(
                  text: 'Feedback',
                  icon: 'images/settings/feedback.svg',
                ),
              ),
              SettingsRow(
                text: 'Share app',
                icon: 'images/settings/share.svg',
              ),
              GestureDetector(
                onTap: (){
                  Navigator.pushNamed(context, ImageAttributionScreen.route);
                },
                child: SettingsRow(
                  text: 'Image attribution',
                  icon: 'images/settings/privacy_policy.svg',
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
            ],

          ),
        ),

      ),
    );
  }
}
