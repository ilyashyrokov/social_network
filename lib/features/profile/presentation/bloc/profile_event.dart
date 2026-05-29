part of 'profile_bloc.dart';

abstract class ProfileEvent {}

class ProfileUpdateRequested extends ProfileEvent {
  final Input$EditProfileRequest input;

  ProfileUpdateRequested(this.input);
}
