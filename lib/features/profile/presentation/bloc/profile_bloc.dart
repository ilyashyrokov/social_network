import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/data/repositories/s3_repository.dart';
import '../../../../graphql/generated/schema.graphql.dart';
import '../../../../features/auth/data/auth_queries.graphql.graphql.dart';
import '../../data/repositories/profile_repository.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository repository;
  final S3Repository s3repository;

  ProfileBloc(this.repository, this.s3repository) : super(ProfileInitial()) {
    on<ProfileUpdateRequested>((event, emit) async {
      emit(ProfileLoading());
      try {
        var input = event.input;

        // Если в avatarUrl передан локальный путь (начинается не с http), загружаем его
        if (input.avatarUrl != null &&
            input.avatarUrl!.isNotEmpty &&
            !input.avatarUrl!.startsWith('http')) {
          final uploadedUrl = await s3repository.uploadImage(
            File(input.avatarUrl!),
            'AVATARS',
          );
          input = input.copyWith(avatarUrl: uploadedUrl);
        }

        final result = await repository.updateProfile(input);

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
