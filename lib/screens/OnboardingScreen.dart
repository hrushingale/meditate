
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/main.dart';

import 'package:meditation/screens/WakeUpScreen.dart';
import 'package:meditation/widgets/OnboardingImage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../BottomNav.dart';

class OnboardingScreen extends StatefulWidget {
  static const route='/onboarding';

  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController pageController=PageController(initialPage: 0);
  int currentPage=0;


  Future fetchPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final onboardingStatus = prefs.getBool('onboardingStatus')??false;
    return onboardingStatus;
  }



  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }


  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: fetchPrefs(),
      builder: (BuildContext context,AsyncSnapshot<dynamic> snapshot){
        if(snapshot.hasData){



          return (snapshot.data==false)?WillPopScope(
            onWillPop: ()async{
              SystemNavigator.pop();
              return true;

            },
            child: Scaffold(
              backgroundColor: HexColor("#191927"),
              body: Column(
                children: [
                  Expanded(
                    child: PageView(
                      onPageChanged: (index){
                        setState(() {
                          currentPage=index;
                        });
                        print(currentPage);
                      },
                      controller: pageController,
                      children: [
                        OnboardingImage(url: 'images/onboarding/2.svg', text1: 'Start your day with meditation',),
                        OnboardingImage(url: 'images/onboarding/1.svg', text1: 'Create your meditation schedule',),
                        OnboardingImage(url: 'images/onboarding/3.svg', text1: 'Recharge yourself through meditation',),

                      ],

                    ),
                  ),
                  SmoothPageIndicator(
                    controller: pageController,
                    count: 3,


                    effect: ExpandingDotsEffect(
                        spacing: 10,
                        activeDotColor: HexColor("#DF8D2E"),
                      expansionFactor: 5,

                      dotHeight: 8,
                      dotWidth: 8
                    ),

                    onDotClicked: (index)=>pageController.animateToPage(index, duration: const Duration(milliseconds: 500), curve:  Curves.easeInOut),
                  ),
                  SizedBox(height: 40,),
                  Container(
                      height: 48,
                      width: MediaQuery.of(context).size.width*0.9,
                      child: (currentPage!=2)?ElevatedButton(
                        onPressed: (){
                          pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
                        },
                        style: ElevatedButton.styleFrom(
                            primary: HexColor("#DF8D2E"),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),

                            )
                        ),
                        child: Text("Continue",style: GoogleFonts.inter(textStyle: TextStyle(fontSize: 18,color: HexColor("#474747"),fontWeight: FontWeight.w600)),),


                      ):ElevatedButton(
                        onPressed: (){
                          Navigator.pushNamed(context, TimeScreen.route);



                      },
                        child: Text("Get Started",style: GoogleFonts.inter(textStyle:  TextStyle(fontSize: 18,color: HexColor("#474747"),fontWeight: FontWeight.w600)),),
                        style: ElevatedButton.styleFrom(
                            primary: HexColor("#DF8D2E"),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),

                            )
                        ),
                      )
                  ),


                  (currentPage!=2)?TextButton(onPressed: (){

                    pageController.jumpToPage(2);
                  }, child: Text("Skip",style: GoogleFonts.inter(color: HexColor("#DF8D2E")),)):TextButton(onPressed: (){


                  }, child: Text(""))
                ],
              ),




            ),
          ):BottomNav(dateStream: dateController.stream,);
        }
        else{
          return Center(child: CircularProgressIndicator());
        }


      },

    );
  }
}
