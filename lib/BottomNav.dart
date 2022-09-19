
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/screens/HomeScreen.dart';
import 'package:meditation/screens/MeditationPlaylistScreen.dart';
import 'package:meditation/screens/SettingsScreen.dart';


class BottomNav extends StatefulWidget {

  static const route='/';
  BottomNav({Key? key}) : super(key: key);

  @override
  _BottomNavState createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {

  final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  int _page=1;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();


  }



  final screens=[
    const SettingsScreen(),

    HomeScreen(),
    const MeditationPlaylistScreen(),

  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(


      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavigationKey,
        index: _page,
        height: 55.0,
        items:<Widget>[
          bottomNav("images/bottom_nav/settings.svg",0, "Settings"),
          bottomNav("images/bottom_nav/home.svg",1, "Home"),
          bottomNav("images/bottom_nav/meditation.svg",2, "Meditate"),

        ],
        color: HexColor("#12121E").withOpacity(0.6),
        buttonBackgroundColor: HexColor("#DF8D2E"),
        backgroundColor:  HexColor("#191927"),
        animationCurve: Curves.easeInOut,


        animationDuration: const Duration(milliseconds: 200),

        onTap: (index) async {
          setState(() {
            _page=index;
          });
          print(_page);
        },
        letIndexChange: (index) => true,
      ),
      body: screens[_page],
    );
  }
  Widget bottomNav(String imgAddress,int pageCheck, String label){
    return (pageCheck==_page)?Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(imgAddress,color:Colors.black,width: 15,height: 15),
        SizedBox(height: 2,),
        Text(label,style: GoogleFonts.inter(fontSize:8,color:
        Colors.black,fontWeight: FontWeight.w600),
          textAlign:
          TextAlign.center,

        ),

      ],
    ):Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(imgAddress,color:Colors.white,width: 15,height: 15,fit: BoxFit.cover),
        SizedBox(height: 5,),
        Text(label,style: GoogleFonts.inter(fontSize:8,color:
        Colors.white,fontWeight: FontWeight.w600),
          textAlign: TextAlign.center,),

      ],
    );
  }
}
