import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/theme/app_dimensions.dart';
import 'package:social_network/core/ui/app_bars/exit_app_bar.dart';
import 'package:social_network/core/ui/buttons/text_buttons/app_text_button.dart';
import 'package:social_network/core/ui/date_picker/app_date_picker.dart';
import 'package:social_network/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:social_network/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:social_network/features/profile/presentation/controllers/profile_controllers.dart';
import 'package:social_network/features/profile/presentation/widgets/account_info_section.dart';
import 'package:social_network/features/profile/presentation/widgets/gender_section.dart';
import 'package:social_network/features/profile/presentation/widgets/personal_info_section.dart';
import 'package:social_network/features/profile/presentation/widgets/profile_header.dart';

import '../../../../core/utils/show_image_action_sheet.dart';
import '../../../../graphql/generated/schema.graphql.dart';
import '../../../auth/data/auth_queries.graphql.graphql.dart';
import '../mixins/profile_mixins.dart';
import '../widgets/birth_date_section.dart';

@RoutePage()
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with ProfileFormMixin {
  late ProfileControllers _controllers;

  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    Query$userMe$userMe? user;
    if (authState is AuthAuthenticated) {
      user = authState.user;
    }

    _controllers = ProfileControllers(
      firstNameVal: user?.firstName,
      lastNameVal: user?.lastName,
      surnameVal: user?.middleName,
      birthdayVal: formatDate(user?.birthDate),
      emailVal: user?.email,
      phoneVal: user?.phone,
      countryVal: user?.country,
    );

    initialAvatarUrl = user?.avatarUrl;
    if (user?.gender != null) {
      selectedGender = fromJson$Enum$GenderType(user!.gender!);
      if (selectedGender == Enum$GenderType.$unknown) selectedGender = null;
    }
    if (user?.birthDate != null) {
      selectedDate = DateTime.tryParse(user!.birthDate!);
    }
  }

  @override
  void dispose() {
    _controllers.dispose();
    super.dispose();
  }

  void showDatePicker() {
    AppDatePicker.show(
      context,
      initialDate: selectedDate ?? DateTime(2000, 1, 1),
      onConfirm: (date) {
        setState(() {
          selectedDate = date;
          _controllers.birthday.text = formatDate(date.toIso8601String());
        });
      },
    );
  }

  void _onSave() {
    final request = Input$EditProfileRequest(
      email: _controllers.email.text,
      firstName: _controllers.firstName.text.isEmpty
          ? null
          : _controllers.firstName.text,
      lastName: _controllers.lastName.text.isEmpty
          ? null
          : _controllers.lastName.text,
      middleName: _controllers.surname.text.isEmpty
          ? null
          : _controllers.surname.text,
      phone: _controllers.phone.text.isEmpty ? null : _controllers.phone.text,
      country: _controllers.country.text.isEmpty
          ? null
          : _controllers.country.text,
      gender: selectedGender,
      birthDate: selectedDate?.toIso8601String().split('T')[0],
      avatarUrl: selectedImage?.path ?? initialAvatarUrl,
    );

    context.read<ProfileBloc>().add(ProfileUpdateRequested(request));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is ProfileSuccess) {
          context.read<AuthBloc>().add(AuthUserUpdated(state.user));
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile updated successfully')),
          );
        } else if (state is ProfileFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error: ${state.message}')));
        }
      },
      child: Scaffold(
        appBar: ExitAppBar(
          title: 'Profile',
          actionButton: BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoading) {
                return const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                );
              }
              return AppTextButton(onPressed: _onSave, label: 'Done');
            },
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: AppDimensions.appScreenPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProfileHeader(
                    selectedImage: selectedImage,
                    avatarUrl: initialAvatarUrl,
                    onImageSelected: () => showImageActionSheet(
                      context,
                      onImagePicked: (file) =>
                          setState(() => selectedImage = file),
                      showDelete: true,
                      onDelete: () => setState(() {
                        selectedImage = null;
                        initialAvatarUrl = null;
                      }),
                    ),
                    onImageDeleted: () => setState(() {
                      selectedImage = null;
                      initialAvatarUrl = null;
                    }),
                  ),
                  const SizedBox(height: 32),
                  PersonalInfoSection(
                    firstNameController: _controllers.firstName,
                    lastNameController: _controllers.lastName,
                    surnameController: _controllers.surname,
                  ),
                  const SizedBox(height: 32),
                  GenderSection(
                    selectedGender: selectedGender,
                    onGenderChanged: (val) =>
                        setState(() => selectedGender = val),
                  ),
                  const SizedBox(height: 32),
                  BirthDateSection(
                    controller: _controllers.birthday,
                    selectedDate: selectedDate,
                    onDateTap: showDatePicker,
                  ),
                  const SizedBox(height: 32),
                  AccountInfoSection(
                    emailController: _controllers.email,
                    phoneController: _controllers.phone,
                    countryController: _controllers.country,
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
