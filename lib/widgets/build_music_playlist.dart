import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/main.dart';
import 'package:meditation/model/Boxes.dart';
import 'package:meditation/model/DayCards.dart';

class BuildMusicPlaylist extends StatefulWidget {

DayCards music;
bool tapped;
bool showFav;
  BuildMusicPlaylist({Key? key,required this.music,required this.tapped,required this.showFav}) : super(key: key);

  @override
  State<BuildMusicPlaylist> createState() => _BuildMusicPlaylistState();
}

class _BuildMusicPlaylistState extends State<BuildMusicPlaylist> {
  bool heart=false;

  bool isPresent(DayCards dayCards){
    final box=Boxes.getDailyData();
    final elements=box.values.where((element) => element.fav);
    final elements1=elements.where((element) => element.title==dayCards.title);
    if(elements1.isNotEmpty){
      return true;
    }
    print("false");
    return false;



  }



  Future<void> addToDB() async {
    final box=Boxes.getDailyData();
    final elements=box.values.where((element)=>element.title==widget.music.title);

    if(elements.isNotEmpty){
      print("poresent");
      elements.forEach((element) {
        element.fav=false;
        element.save();
      });
      refreshController.add(1);

      print("deleted");
    }
    else{
      final addData=DayCards()
        ..dateTime=DateTime.now()
        ..title=widget.music.title
        ..timeOfDay=widget.music.timeOfDay
        ..hour=widget.music.hour
        ..minutes=widget.music.minutes
        ..tapped=false
        ..notes=widget.music.notes
        ..image=widget.music.image
        ..time=0
        ..url=widget.music.url
        ..startDate=widget.music.startDate
        ..endDate=widget.music.endDate
        ..type="fav"
        ..weekly=[]
        ..fav=true;


      box.add(addData);
    }









  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    heart=widget.music.fav;
    // isPresent();
    // setState(() {
    //     isPresent();
    // });
  }


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.topRight,
          children:[
            CachedNetworkImage(


              imageUrl: widget.music.image,
              imageBuilder: (context, imageProvider) {
                return Container(
                  width: MediaQuery.of(context).size.width*0.28,
                  height: MediaQuery.of(context).size.height*0.18,
                  decoration: BoxDecoration(
                      border:Border.all(
                          color: (widget.tapped)?HexColor("#DF8D2E"):Colors.transparent,
                          width: 1
                      ),
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover
                      )
                  ),
                );
              },
              // placeholder: (context,url)=>LoadingScreen(),
            ),
            widget.tapped?Container(
              width: 27,
              height: 27,
              decoration: BoxDecoration(
                color: HexColor("#DF8D2E"),
                borderRadius: BorderRadius.only(topRight: Radius.circular(8),bottomLeft: Radius.circular(10)),
              ),
              child: Icon(Icons.check,color: HexColor("#DADADA"),size: 15,),

            ):Container(),
            // Container(
            //   width: MediaQuery.of(context).size.width*0.25,
            //
            //   decoration: BoxDecoration(
            //       borderRadius: BorderRadius.circular(10),
            //       border:Border.all(
            //           color: (widget.tapped)?HexColor("#DF8D2E"):Colors.transparent,
            //           width: 1
            //       ),
            //       boxShadow: const [
            //         BoxShadow(
            //
            //           blurRadius: 10,
            //         ),
            //       ]
            //
            //   ),
            //   child: Stack(
            //       alignment: Alignment.topRight,
            //
            //       children:[
            //
            //
            //         Center(child: ClipRRect(
            //           borderRadius: BorderRadius.circular(10),
            //           child: Image.network(
            //
            //             "https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com"
            //                 "/o/images%2Fmusic_playlist.png?alt=media&token=d9eddc29-58a8-4223-9a50-7a8a0e5c4b00",
            //             fit: BoxFit.cover,
            //             loadingBuilder:(BuildContext context, Widget child,ImageChunkEvent? loadingProgress) {
            //               if (loadingProgress == null) return child;
            //               return Center(
            //                 child: CircularProgressIndicator(
            //                   value: loadingProgress.expectedTotalBytes != null ?
            //                   loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
            //                       : null,
            //                 ),
            //               );
            //             },
            //
            //
            //           ),
            //         )),
            //         widget.tapped?Container(
            //           width: 27,
            //           height: 27,
            //           decoration: BoxDecoration(
            //             color: HexColor("#DF8D2E"),
            //             borderRadius: BorderRadius.only(topRight: Radius.circular(8),bottomLeft: Radius.circular(10)),
            //           ),
            //           child: Icon(Icons.check,color: HexColor("#DADADA"),size: 15,),
            //
            //         ):Container(),
            //
            //       ]
            //   ),
            // ),
            (widget.showFav)?IconButton(

                onPressed: (){


                  // final box=Boxes.getDailyData();
                  // if(widget.music.fav){
                  //   widget.music.fav=!widget.music.fav;
                  //   widget.music.save();
                  //   print("present");
                  // }
                  // else{
                  //   addToDB();
                  //
                  //   print("not present");
                  //
                  // }
                  // isPresent();
                  //
                  // refreshController.add(1);
                  // setState(() {
                  //
                  // });
                  heart=!heart;
                  addToDB();

                  setState(() {

                  });









                },
                icon: (isPresent(widget.music))?const Icon(
                  Icons.favorite_rounded,
                  color: Colors.red,
                  size: 25,

                ):Icon(
                  Icons.favorite_border_rounded,
                  color: HexColor("#D16835"),
                  size: 25,

                )

            ):Container(),
          ] ,
        ),
        SizedBox(height: 10,),
        Container(
          width: 100,
          child: Text(
              widget.music.title,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white
              ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
