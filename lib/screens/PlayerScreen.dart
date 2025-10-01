import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';

import 'package:meditation/model/Boxes.dart';
import 'package:meditation/model/DayCards.dart';
import 'package:meditation/screens/LoadingScreen.dart';
import 'package:meditation/screens/SelectMeditation.dart';





class PlayerScreen extends StatefulWidget {

  DayCards dayCards;
  PlayerScreen({Key? key,required this.dayCards}) : super(key: key);

  static const route='/playerscreen';


  @override
  _PlayerScreenState createState() => _PlayerScreenState();
}



class _PlayerScreenState extends State<PlayerScreen> {

  late bool heartTapped;


  final audioPlayer=AudioPlayer();
  bool isMute=false;
  Duration _duration= new Duration();
  Duration _position= new Duration();



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      heartTapped=widget.dayCards.fav;
    });

    setAudio();

  }




  Future setAudio() async{

    audioPlayer.setAudioSource(
        AudioSource.uri(
            Uri.parse(widget.dayCards.url),
            tag: MediaItem(

              title: widget.dayCards.title,
              id: widget.dayCards.url,
              artUri: Uri.parse('https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com/o/app_icon.png?alt=media&token=29cf9c64-a3ca-4452-9a48-dc041cda856d'),


            )
        ));

    audioPlayer.durationStream.listen((event) {
      setState(() {
        _duration=event!;

      });



    });


    audioPlayer.positionStream.listen((event) {

      setState(() {
        _position=event;
      });
      if((_position.inSeconds/_duration.inSeconds)>=0.5){

        setState(() {

          widget.dayCards.tapped=true;
        });

        widget.dayCards.save();
      }

      if(audioPlayer.position==audioPlayer.duration){
        print("clip ended");
        audioPlayer.stop();

      }
    });
    audioPlayer.play();



  }




  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    audioPlayer.dispose();
  }

  Future<void> addToDB() async {
    final box=Boxes.getDailyData();


    final addData=DayCards()
      ..dateTime=DateTime.now()
      ..title=widget.dayCards.title
      ..timeOfDay=widget.dayCards.timeOfDay
      ..hour=widget.dayCards.hour
      ..minutes=widget.dayCards.minutes
      ..tapped=false
      ..notes=widget.dayCards.notes
      ..image=widget.dayCards.image
      ..time=0
      ..url=widget.dayCards.url
      ..startDate=widget.dayCards.startDate
      ..endDate=widget.dayCards.endDate
      ..type="fav"
      ..weekly=[]
      ..fav=true;


    box.add(addData);





  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(

      child: (_duration!=Duration.zero||widget.dayCards.url.isEmpty)?Scaffold(
        body: Container(

          decoration: (widget.dayCards.url.isNotEmpty)?BoxDecoration(

            image: DecorationImage(
              image: NetworkImage(widget.dayCards.image),
              fit: BoxFit.cover,
            ),
          ):BoxDecoration(

              color: HexColor("#191927")

          ),
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    IconButton(
                      onPressed: (){
                        Navigator.pop(context);

                      },
                      icon: SvgPicture.asset("images/playerscreen/cross_circle.svg"),

                    ),



                    IconButton(
                        onPressed: (){
                          // setState(() {
                          //
                          //   heartTapped=!heartTapped;
                          //
                          //
                          // });


                          final box=Boxes.getDailyData();
                          if(box.values.contains(widget.dayCards)){
                            widget.dayCards.fav=!widget.dayCards.fav;
                            widget.dayCards.save();
                            print("present");
                          }
                          else{
                            addToDB();

                            print("not present");

                          }

                          // if(widget.dayCards.fav){
                          //   final box=Boxes.getFavMusic();
                          //   final element=box.values.where((element) => element.title==widget.dayCards.title);
                          //
                          // }
                          // widget.dayCards.fav=!widget.dayCards.fav;
                          // widget.dayCards.save();
                          // final box=Boxes.getFavMusic();
                          // MusicFav musicFav=MusicFav()
                          // ..title=widget.dayCards.title
                          // ..tapped=widget.dayCards.tapped
                          // ..img=widget.dayCards.image
                          // ..url=widget.dayCards.url;
                          //
                          // box.add(musicFav);

                        },
                        icon: SvgPicture.asset(
                          "images/playerscreen/heart.svg",

                          color: (widget.dayCards.fav)?HexColor("#F01E1E"):Colors.white,
                        )

                    )


                  ],
                ),
              ),
              Text(
                widget.dayCards.title,
                style: GoogleFonts.roboto(
                    fontSize: 36,
                    color: HexColor("#DADADA"),
                    fontWeight: FontWeight.bold

                ),
                textAlign: TextAlign.center,
              ),
              (widget.dayCards.url.isEmpty)?TextButton(
                  onPressed: (){

                    Navigator.push(context, MaterialPageRoute(builder: (context)=>

                    SelectMeditation(dayCards: widget.dayCards,)

                    ));


                  },

                  child: Text(
                    "Select meditation",

                    style: GoogleFonts.roboto(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: HexColor("#DF8D2E")

                    ),


                  )

              ):Container(),
              Padding(
                padding: const EdgeInsets.only(bottom: 40.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            Container(
                              height: 42,
                              width: 42,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: HexColor("#4F4F4F")

                              ),
                              child: IconButton(
                                  onPressed: (){
                                    setState(() {
                                      isMute=!isMute;
                                    });
                                    if(isMute){
                                      audioPlayer.setVolume(0);
                                    }
                                    else{
                                      audioPlayer.setVolume(0.5);
                                    }
                                  },
                                  icon: SvgPicture.asset(
                                    isMute?"images/playerscreen/volume_off.svg":"images/playerscreen/volume_up.svg",
                                    width: 20, height: 20,
                                    color: HexColor("#DF8D2E"),
                                  )),
                            ),
                            SizedBox(height: 10,),
                            Text(
                              isMute?"Unmute":"Mute",
                              style: GoogleFonts.inter(

                                  color: HexColor("#C0C0C0"),
                                  fontSize: 7,
                                  fontWeight: FontWeight.w600
                              ),
                            )
                          ],
                        ),
                        SizedBox(width: 20,),
                        Column(

                          children: [
                            Container(
                              width: 76,
                              height: 76,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: HexColor("#DF8D2E")

                              ),
                              child: IconButton(
                                onPressed: ()async{
                                  audioPlayer.playing?audioPlayer.pause():audioPlayer.play();


                                },
                                icon: (widget.dayCards.url.isNotEmpty)?Icon(
                                  audioPlayer.playing?Icons.pause:Icons.play_arrow_rounded,
                                  color: HexColor("#DADADA"),
                                  size: 36,

                                ):Icon(
                                  Icons.play_arrow_rounded,
                                  color: HexColor("#DADADA"),
                                  size: 36,

                                ),
                              ),
                            ),
                            SizedBox(height: 10,),

                            Text(
                              audioPlayer.playing?"Pause":"Play",
                              style: GoogleFonts.inter(

                                  color: HexColor("#C0C0C0"),
                                  fontSize: 7,
                                  fontWeight: FontWeight.w600
                              ),
                            )
                          ],
                        ),
                        SizedBox(width: 20,),

                        Column(

                          children: [
                            Container(
                              height: 42,
                              width: 42,
                              decoration: BoxDecoration(

                                  color: HexColor("#4F4F4F"),
                                  shape: BoxShape.circle

                              ),
                              child: IconButton(
                                  onPressed: (){
                                    audioPlayer.stop();
                                  },
                                  icon: Icon(Icons.stop_rounded,color: HexColor("#DF8D2E"),size: 20)),
                            ),
                            SizedBox(height: 10,),

                            Text(
                              "Stop",
                              style: GoogleFonts.inter(
                                  color: HexColor("#C0C0C0"),
                                  fontSize: 7,
                                  fontWeight: FontWeight.w600
                              ),
                            )

                          ],
                        )


                      ],

                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,

                      children: [
                        Container(
                          alignment: Alignment.center,
                          width: MediaQuery.of(context).size.width*0.7,
                          child: SliderTheme(
                            data: const SliderThemeData(
                                trackHeight: 2,

                                thumbShape: RoundSliderThumbShape(enabledThumbRadius: 5)),

                            child: Slider(

                                activeColor: HexColor("#DF8D2E"),
                                inactiveColor: Colors.white,
                                min: 0.0,
                                max: _duration.inSeconds.toDouble(),
                                thumbColor: HexColor("#DF8D2E"),
                                value: _position.inSeconds.toDouble(),
                                onChanged: (value){

                                  Duration newDuration=Duration(seconds: value.toInt());
                                  audioPlayer.seek(newDuration);


                                }


                            ),
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.only(left: MediaQuery.of(context).size.width*0.02,right: MediaQuery.of(context).size.width*0.05),
                          child: Row(
                            children: [
                              Text(_position.toString().split(":")[1]+":"+_position.toString().split(":")[2].split(".")[0],style: GoogleFonts.inter(fontSize:10, color: Colors.white,fontWeight: FontWeight.w600),),
                              Text(" / ",style: GoogleFonts.inter(fontSize:10, color: Colors.white,fontWeight: FontWeight.w600),),

                              Text(_duration.toString().split(":")[1]+":"+_duration.toString().split(":")[2].split(".")[0],style: GoogleFonts.inter(fontSize:10, color: Colors.white,fontWeight: FontWeight.w600),),


                            ],
                          ),
                        ),

                      ],
                    ),

                  ],
                )
              ),


            ],
          ),




        ),

      ):LoadingScreen()



    );








  }


}
