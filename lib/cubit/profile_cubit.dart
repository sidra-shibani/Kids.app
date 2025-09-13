import 'package:bloc/bloc.dart';
import 'package:kids_app/controller/api_service.dart';
import 'package:kids_app/controller/courser_web_servers.dart';
import 'package:kids_app/controller/user_service.dart';
import 'package:kids_app/cubit/username_cubit.dart';
import 'package:kids_app/model/category_model.dart';
import 'package:kids_app/model/courses.dart';
import 'package:kids_app/model/profile_model.dart';
import 'package:kids_app/model/username_model.dart';
import 'package:meta/meta.dart';

class ProfileCubit extends Cubit<UserState<ProfileResponse>> {
  final UserService username;

  ProfileCubit(this.username) : super(UserLoading<ProfileResponse>());

  Future<void> fetchprofile() async {
    emit(UserLoading());

    final response = await username.getprofile();
    print(response);
    response.fold((error) {
      emit(UserError(error.message));
    }, (data) => emit(UserLoaded(data)));
  }
}

class categoryCubit extends Cubit<UserState<CategoryResponse>> {
  final UserService username;

  categoryCubit(this.username) : super(UserLoading<CategoryResponse>());

  Future<void> fetchCategory() async {
    emit(UserLoading());

    final response = await username.getCategory();
    print(response);
    response.fold((error) {
      emit(UserError(error.message));
    }, (data) => emit(UserLoaded(data)));
  }
}
