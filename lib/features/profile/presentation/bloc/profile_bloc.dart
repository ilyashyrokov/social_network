import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../graphql/generated/schema.graphql.dart';
import '../../../../features/auth/data/auth_queries.graphql.graphql.dart';
import '../../data/repositories/profile_repository.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository repository;

  ProfileBloc(this.repository) : super(ProfileInitial()) {
    on<ProfileUpdateRequested>((event, emit) async {
      emit(ProfileLoading());
      try {
        final result = await repository.updateProfile(event.input);
        
        if (result.hasException) {
          emit(ProfileFailure(result.exception.toString()));
          return;
        }

        final data = result.data?['userEditProfile'];
        if (data == null) {
          emit(ProfileFailure('No data returned'));
          return;
        }

        if (data['problem'] != null) {
          emit(ProfileFailure(data['problem']['message'] ?? 'Unknown error'));
          return;
        }

        final user = Query$userMe$userMe.fromJson(data['user']);
        emit(ProfileSuccess(user));
      } catch (e) {
        emit(ProfileFailure(e.toString()));
      }
    });
  }
}
