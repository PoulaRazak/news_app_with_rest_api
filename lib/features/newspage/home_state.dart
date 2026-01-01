part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

class HomeInitial extends HomeState {}
class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final List<ArticleModel> model;
  HomeSuccess(this.model);
}

class HomeFailure extends HomeState {
  final String msg;
  HomeFailure(this.msg);
}



