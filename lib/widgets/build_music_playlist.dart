import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:meditation/model/DayCards.dart';

class BuildMusicPlaylist extends StatelessWidget {

DayCards music;
bool tapped;
  BuildMusicPlaylist({Key? key,required this.music,required this.tapped}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width*0.25,

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border:Border.all(
                    color: (tapped)?HexColor("#DF8D2E"):Colors.transparent,
                    width: 1
            ),
            boxShadow: const [
              BoxShadow(

                blurRadius: 10,
              ),
            ]

          ),
          child: Stack(
            alignment: Alignment.topRight,

              children:[


                Center(child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(

                    "https://firebasestorage.googleapis.com/v0/b/meditation-e352c.appspot.com"
                        "/o/images%2Fmusic_playlist.png?alt=media&token=d9eddc29-58a8-4223-9a50-7a8a0e5c4b00",
                    fit: BoxFit.cover,
                    loadingBuilder:(BuildContext context, Widget child,ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null ?
                          loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },


                  ),
                )),
            tapped?Container(
              width: 27,
              height: 27,
              decoration: BoxDecoration(
                color: HexColor("#DF8D2E"),
                borderRadius: BorderRadius.only(topRight: Radius.circular(8),bottomLeft: Radius.circular(10)),
              ),
              child: Icon(Icons.check,color: HexColor("#DADADA"),size: 15,),

            ):Container(),

          ]
          ),
        ),
        Container(
          width: 100,
          child: Text(
              music.title,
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
