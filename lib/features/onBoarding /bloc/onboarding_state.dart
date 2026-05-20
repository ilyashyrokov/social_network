part of 'onboarding_bloc.dart';

sealed class OnboardingState {}

class OnboardingLoading extends OnboardingState {}

class OnboardingLoaded extends OnboardingState {}
