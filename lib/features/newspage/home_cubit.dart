import 'package:flutter/cupertino.dart';
import 'package:newsflutterapp/features/model/article_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final dio=Dio();

  Future<void>getHeadLineData()async{

    try{
      emit(HomeLoading());
      final Response response=await dio.get(
        "https://newsapi.org/v2/everything",
        queryParameters: {
          'q': 'everything',
          'apiKey':'d2ef1aaa15ce40d28d819201d76a24f4'
        }
      );
      final articals =response.data['articles'] as List;
      print(articals);
      final data= articals.map((art) => ArticleModel.fromJson(art),).toList();
      print(data);
      emit(HomeSuccess(data));
    }on DioException catch(e){
      print(e.message??"There is a Problem");
      emit(HomeFailure(e.message??""));
    }catch(e){
      print(e.toString()??"there is an erorr");
      emit(HomeFailure(e.toString()??""));
    }

  }

  Future<void>SearchEndPoint({required String query})async{

    try{
      emit(HomeLoading());
      final Response response=await dio.get(
          "https://newsapi.org/v2/everything",
          queryParameters: {
            'q': query,
            'apiKey':'d2ef1aaa15ce40d28d819201d76a24f4'
          }
      );
      final articals =response.data['articles'] as List;
      print(articals);
      final data= articals.map((art) => ArticleModel.fromJson(art),).toList();
      print(data);
      emit(HomeSuccess(data));
    }on DioException catch(e){
      print(e.message??"There is a Problem");
      emit(HomeFailure(e.message??""));
    }catch(e){
      print(e.toString()??"there is an erorr");
      emit(HomeFailure(e.toString()??""));
    }

  }
}
