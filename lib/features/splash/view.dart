import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newsflutterapp/core/resources/app_images.dart';

import '../newspage/view.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState(){
    super.initState();

    Future.delayed(Duration(seconds: 3)).then((value) {
      if(mounted){
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) {
          return NewsPage();
        },));
      }
    },);
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor:Color(0xff001F3F) ,),
      backgroundColor: Color(0xff001F3F),
      body:
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 100),
            child: Row(
              children: [
                Image.asset(AppImages.splashImage,
                width: 158,
                  height: 158,
                ),
                Image.asset(AppImages.splashText,
                width: 180,
                  height: 31,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
