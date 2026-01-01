import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newsflutterapp/core/resources/app_images.dart';
import 'package:newsflutterapp/features/newsdetail/view.dart';
import 'package:newsflutterapp/features/search/user_search.dart';

import '../../widgets/search_item.dart';
import '../newspage/home_cubit.dart';

class SearchPage extends StatelessWidget {
   SearchPage({super.key, required this.search});
final String search;
   
  List<String>  titles=[
    "Chhattisgarh Polls: Ex\nCong MLA Blames TS Deo..",
    "Chhattisgarh Polls: Ex Cong\n MLA Blames TS Deo..",
    "CM Announcement: Rajasthan\n BJP Chief on Delay..",
    "Chhattisgarh Polls: Ex\nCong MLA Blames TS Deo..",
    "CM Announcement: Rajasthan\n BJP Chief on Delay..",
    "Chhattisgarh Polls: Ex\nCong MLA Blames TS Deo..",
    "Chhattisgarh Polls: Ex Cong\n MLA Blames TS Deo..",
    "CM Announcement: Rajasthan\n BJP Chief on Delay..",
    "Chhattisgarh Polls: Ex\nCong MLA Blames TS Deo..",
    "CM Announcement: Rajasthan\n BJP Chief on Delay..",
  ];
  List<String> images=[AppImages.searchOne,AppImages.searchTwo,AppImages.searchThree,
    AppImages.searchFour,AppImages.NewsOne,AppImages.searchOne,AppImages.searchTwo,AppImages.searchThree,
    AppImages.searchFour,AppImages.NewsOne];
  List<String> date= ["June 13,2024","June 12,2024","June 11,2024","June 10,2024",
    "June 10,2024","June 13,2024","June 12,2024","June 11,2024","June 10,2024","June 10,2024"];
  List<String> authers=["Rana Mohy","Rana Mohy","Rana Mohy","Rana Mohy",
    "Rana Mohy","Rana Mohy","Rana Mohy","Rana Mohy","Rana Mohy","Rana Mohy"];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => HomeCubit()..SearchEndPoint(query: search),
  child: Scaffold(
      backgroundColor: Colors.white,
    appBar: AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
    scrolledUnderElevation: 0,
    title: Text("Search Results",
    style: GoogleFonts.inter(
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
    ),
    centerTitle: true,
    leading: GestureDetector(
        onTap:
        () {
          Navigator.pop(context);
        }
        ,
        child: Icon(Icons.arrow_back)),
    ),
      body: BlocBuilder<HomeCubit, HomeState>(
  builder: (context, state) {
    print("============$state=================");
    if(state is HomeLoading){
      return Center(child: CircularProgressIndicator(),);
    }
    if(state is HomeFailure){
      return Center(child: Text(state.msg),);
    }
    if(state is HomeSuccess) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: state.model.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap:
                    () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                        return DetailsPage(model: state.model[index]);                      },));
                    }
                    ,
                    child: SearchItem(
                      searchTitle: state.model[index].title ?? "",
                      searchImage: state.model[index].urlToImg??"",
                      searchDate: state.model[index].publishedAt??"",
                      searchAuther: state.model[index].author??"",),
                  );
                },),
            )
          ],
        ),

      );
    }
    return SizedBox();
    },

),
    ),
);
  }
}
