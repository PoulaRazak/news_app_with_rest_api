import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/resources/app_images.dart';

class SearchItem extends StatelessWidget {
  const SearchItem({super.key, required this.searchTitle, required this.searchImage, required this.searchDate, required this.searchAuther});
  final String searchTitle;
  final String searchImage;
  final String searchDate;
  final String searchAuther;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            flex: 3,
            child: Column(
              children: [
                Text(searchTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,

                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  spacing: 6,
                  children: [
                    Flexible(
                      child: Text(searchAuther,
                        style: GoogleFonts.inter(
                          color: Color(0xffD2B0B0),
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],)

              ],
            ),
          ),

          Expanded(
            flex: 2,
            child: Image.network(
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.error,color: Colors.red,);
              },
              searchImage,
            ),
          ),
        ],
      ),
    ) ;
  }
}
