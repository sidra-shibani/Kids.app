import 'package:bloc/bloc.dart';
import 'package:kids_app/controller/api_service.dart';
import 'package:kids_app/controller/courser_web_servers.dart';
import 'package:kids_app/controller/user_service.dart';
import 'package:kids_app/model/courses.dart';
import 'package:kids_app/model/username_model.dart';
import 'package:meta/meta.dart';

part 'user_state.dart';

class UsernameCubit extends Cubit<UserState<UsernameResponse>> {
  final UserService username;

  UsernameCubit(this.username) : super(UserLoading<UsernameResponse>());

  Future<void> fetchusername() async {
    emit(UserLoading());

    final response = await username.getUsername();
    print(response);
    response.fold((error) {
      emit(UserError(error.message));
    }, (data) => emit(UserLoaded(data)));
  }
}
