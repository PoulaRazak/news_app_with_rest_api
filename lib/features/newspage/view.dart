import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:newsflutterapp/core/resources/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newsflutterapp/core/resources/app_images.dart';
import 'package:newsflutterapp/features/newspage/home_cubit.dart';

import '../../widgets/news_item.dart';
import '../newsdetail/view.dart';
import '../search/user_search.dart';
import '../search/view.dart';

class NewsPage extends StatelessWidget {
   NewsPage({super.key});

  List<String>  subtitle=[
    "Chhattisgarh Polls: Ex Cong\n MLA Blames TS Deo For Losing\n Power",
    "Chhattisgarh Polls: Ex Cong\n MLA Blames TS Deo For Losing\n Power",
    "CM Announcement: Rajasthan\n BJP Chief on Delay in Govt\n Formation",
    "CM Announcement LIVE: BJP\n Legislative Party Meeting for\n Chhattisgarh Tomorrow",
    "CM Announcement LIVE: BJP\n Legislative Party Meeting for\n Chhattisgarh Tomorrow",
  ];
  List<String> images=[AppImages.NewsOne,AppImages.NewsTwo,AppImages.NewsThree,
    AppImages.NewsFour,AppImages.NewsFive];
  List<String> date= ["June 13,2024","June 12,2024",
    "June 11,2024","June 10,2024","June 10,2024"];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => HomeCubit()..getHeadLineData(),
  child: Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade100,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading:
        Padding(
          padding: const EdgeInsets.all(9.0),
          child: SizedBox(child:CircleAvatar(
            radius:1 ,
            backgroundColor: Colors.white,
            child:Icon(Icons.menu_outlined,
              color: AppColors.primaryColor,
              size: 21,

            ) ,) , ),
        ),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 9,horizontal: 2),
              child: SizedBox(child:
              CircleAvatar(
                backgroundColor: Colors.white,
                child: GestureDetector(
                  onTap:
                  () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                      return UserSearch();
                    },));
                  }
                  ,
                  child: SvgPicture.asset("assets/icons/search-md.svg",
                    colorFilter: ColorFilter.mode(AppColors.primaryColor, BlendMode.srcIn),
                  ),
                )
                ,),),
            ),


            Padding(
              padding: const EdgeInsets.symmetric(vertical: 9,horizontal: 4),
              child: SizedBox(child:
              CircleAvatar(
                backgroundColor: Colors.white,
                child: SvgPicture.asset("assets/icons/Icon.svg",
                colorFilter: ColorFilter.mode(AppColors.primaryColor, BlendMode.srcIn),
                )
                ,),),
            )
          ],

      ),

      body:
         Padding(
          padding: const EdgeInsets.all(8.0),
          child: BlocBuilder<HomeCubit, HomeState>(
  builder: (context, state) {
    print("============$state=================");
    if(state is HomeLoading){
      return Center(child: CircularProgressIndicator(),);
    }
    if(state is HomeFailure){
      return Center(child: Text(state.msg),);
    }
    if(state is HomeSuccess){
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Breaking News",
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    fontSize: 16
                ),
              ),
              GestureDetector(
                onTap:
                () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                    return DetailsPage(model: state.model[0]);
                  },));
                }
                ,
                child: Text("Show More",
                  style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      color: AppColors.secondryColor,
                      fontSize: 12
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Image.network(state.model[0].urlToImg??
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT3fGg33KuieCuoDec57yDDJCiFcNmSLMBSwg&s"
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,

            child: Row(
              spacing: 12,
              children: [
                GestureDetector(
                  child: Container(
                    alignment: Alignment.center,
                    height: 39,
                    width: 59,
                    decoration: BoxDecoration(
                      color: AppColors.orangeColor,
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: GestureDetector(
                      onTap:
                      () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                          return SearchPage(search: 'everything',);
                        },));
                      }
                      ,
                      child: Text("All",
                        style: GoogleFonts.inter(
                            fontSize: 16
                        ),
                      ),
                    ),
                  ),
                ),

                GestureDetector(
                  onTap:
                  () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                      return SearchPage(search: 'Travel',);
                    },));
                  }
                  ,
                  child: Container(
                    alignment: Alignment.center,
                    height: 39,
                    width: 86,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(color: AppColors.primaryColor)
                    ),
                    child: Text("Travel",
                      style: GoogleFonts.inter(
                          fontSize: 16
                      ),
                    ),
                  ),
                ),

                GestureDetector(
                  onTap:
                  () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                      return SearchPage(search: 'Technology');
                    },));
                  }
                  ,
                  child: Container(
                    alignment: Alignment.center,
                    height: 39,
                    width: 130,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(color: AppColors.primaryColor)
                    ),
                    child: Text("Technology",
                      style: GoogleFonts.inter(
                          fontSize: 16
                      ),
                    ),
                  ),
                ),

                GestureDetector(
                  onTap:
                  () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                      return SearchPage(search: "Business");
                    },));
                  }
                  ,
                  child: Container(
                    alignment: Alignment.center,
                    height: 39,
                    width: 116,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(color: AppColors.primaryColor)
                    ),
                    child: Text("Business",
                      style: GoogleFonts.inter(
                          fontSize: 16
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap:
                  () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                      return SearchPage(search: "Entertainment");
                    },));
                  }
                  ,
                  child: Container(
                    alignment: Alignment.center,
                    height: 39,
                    width: 130,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(color: AppColors.primaryColor)
                    ),
                    child: Text("Entertainment",
                      style: GoogleFonts.inter(
                          fontSize: 16
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("News For You",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                GestureDetector(
                  onTap:
                  () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                      return SearchPage(search: 'everything');
                    },));
                  }
                  ,
                  child: Text("Show More",
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: AppColors.secondryColor
                    ),
                  ),
                )

              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: state.model.length,
              itemBuilder: (context, index) =>
                  GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) {
                             return DetailsPage(
                                model: state.model[index + 1],);
                            }

                        ));},
                        child:
                        Column(
                          children: [
                            NewsItem(
                                NewsSubtitle: state.model[index + 1].title ??
                                    "",
                                NewsImage: state.model[index + 1].urlToImg ??
                                    "",
                                NewsDate: state.model[index + 1]
                                    .publishedAt ??
                                    "",
                                AuthorName: state.model[index + 1].author ??
                                    ""),

                            SizedBox(height: 10,)
                          ],
                        )
                      ),),
          )

        ],
      );
    }
    return SizedBox();

  },
),
        ),
    ),
);
  }
}