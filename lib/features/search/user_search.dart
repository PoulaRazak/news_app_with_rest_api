import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newsflutterapp/core/resources/app_colors.dart';
import 'package:newsflutterapp/features/search/view.dart';

import '../newspage/view.dart';

class UserSearch extends StatelessWidget {
  const UserSearch ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(backgroundColor: Colors.white,),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 26),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width:280,
                    height: 48,
                    child: TextFormField(
                      onFieldSubmitted: (value) {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder:
                          (context) =>SearchPage(search: value)
                            ,)
                        );
                      },
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color:Colors.transparent )),
                        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Color(0xff0E0AB1))),
                        hintText: "Search",
                        hintStyle: GoogleFonts.inter(color: Colors.grey),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        suffixIcon: Icon(Icons.cancel,
                        color: Colors.grey,
                        ),
                        prefixIcon: Icon(Icons.search,
                        color: Colors.grey ,
                        ),
                      ),
            
                    ),
                  ),
                  GestureDetector(
                    onTap:
                    () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) {
                        return NewsPage();
                      },));
                    }
                    ,
                    child: Text("Cancel",
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff0E0AB1)
                    ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ) ,
    );
  }
}
