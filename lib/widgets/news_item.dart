import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NewsItem extends StatelessWidget {
  const NewsItem({super.key, required this.NewsSubtitle, required this.NewsImage, required this.NewsDate,required this.AuthorName});

  final String NewsSubtitle;
  final String NewsImage;
  final String NewsDate;
  final String AuthorName;

  @override
  Widget build(BuildContext context) {
    return Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Image.network(NewsImage,
              width: 128,
              height: 81,
              fit: BoxFit.cover,
            ),
          ),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AuthorName,
                  style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600
                  ),
                ),

                Text(NewsSubtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600
                  ),
                ),

                Align(
                  alignment: AlignmentGeometry.centerRight,
                  child: Text(NewsDate,
                    style: GoogleFonts.inter(
                        fontSize: 10,
                        color: Color(0xffD2B0B0),
                        fontWeight: FontWeight.w600
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      );
  }
}

