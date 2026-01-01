import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newsflutterapp/core/resources/app_images.dart';

import '../../core/resources/app_colors.dart';
import '../model/article_model.dart';


class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key, required this.model});
  final ArticleModel model;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.grey.shade100,
        leading:
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: GestureDetector(
            onTap:
            () {
              Navigator.pop(context);
            }
            ,
            child: SizedBox(child:CircleAvatar(
              backgroundColor: Colors.white,
              child:Icon(Icons.arrow_back_ios_new,
                color: AppColors.primaryColor,
                size: 19,

              ) ,) , ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: SizedBox(child:CircleAvatar(
              backgroundColor: Colors.white,
              child: SvgPicture.asset("assets/icons/Vector.svg",

              )

              ) ,) , ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(model.urlToImg??"",
            width: 372 ,
              height: 194,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(model.author??"",
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600
                  ),
                  ),
                ),
                Row(
                  spacing: 4,
                  children: [
                    Icon(Icons.favorite_outline,
                    size: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    Text("200",
                      style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600
                      ),
                    )
                  ],
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: Text(model.publishedAt??"",
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
              ),
            ),
            SizedBox(height: 6,),
            Text(model.title??"",
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 20,),
              Text(model.description??"",
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w500,
                fontSize: 10.4,
              ),
            ),
            SizedBox(height: 4,),

            Text("Xiaomi India has denied exiting the offline market for smart TV sales.The rebuttal comes in response to a claim made by  Super Plastronics Pvt Ltd chief executive officer, Avneet Singh Marwah,\nthat Xiaomi had closed its offline television sales last year,  apparently because it hadceased to serve as a viable business option.",
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w500,
                fontSize: 10.4,
              ),
            ),
            // SizedBox(height: 4,),
            //
            // Text("Underscoring the importance of offline to showcase “the superior quality  of Xiaomi smart TVs, and compare it with other marginal, fragmented  players,” the spokesperson reiterated that Xiaomi will continue to  strengthen its offline business across all categories, smart TVs  included, giving the best experience and choices across channels to its  customers.",
            //   style: GoogleFonts.inter(
            //     fontWeight: FontWeight.w500,
            //     fontSize: 10.4,
            //   ),
            // ),

          ],
        ),
      ),
    );
  }
}
