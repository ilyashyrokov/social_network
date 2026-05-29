import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:social_network/core/theme/app_dimensions.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/avatar/app_avatar.dart';
import 'package:social_network/core/ui/buttons/icon_buttons/app_icon_button.dart';
import 'package:social_network/core/ui/buttons/icon_buttons/round_icon_buttons/round_icon_button.dart';
import 'package:social_network/core/ui/buttons/text_buttons/app_text_button.dart';
import 'package:social_network/core/ui/contols/radio_button/app_radio_button.dart';
import 'package:social_network/core/ui/date_picker/app_date_picker.dart';
import 'package:social_network/core/ui/inputs/app_input.dart';
import 'package:social_network/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:social_network/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:social_network/graphql/generated/schema.graphql.dart';

import '../../../auth/data/auth_queries.graphql.graphql.dart';

@RoutePage()
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _surnameController;
  late final TextEditingController _birthdayController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _countryController;

  Enum$GenderType? _selectedGender;
  DateTime? _selectedDate;
  File? _selectedImage;
  String? _initialAvatarUrl;

  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    Query$userMe$userMe? user;
    if (authState is AuthAuthenticated) {
      user = authState.user;
    }

    _firstNameController = TextEditingController(text: user?.firstName ?? '');
    _lastNameController = TextEditingController(text: user?.lastName ?? '');
    _surnameController = TextEditingController(text: user?.middleName ?? '');
    _birthdayController = TextEditingController(
      text: _formatDate(user?.birthDate),
    );
    _emailController = TextEditingController(text: user?.email ?? '');
    _phoneController = TextEditingController(text: user?.phone ?? '');
    _countryController = TextEditingController(text: user?.country ?? '');

    _initialAvatarUrl = user?.avatarUrl;
    if (user?.gender != null) {
      _selectedGender = fromJson$Enum$GenderType(user!.gender!);
      if (_selectedGender == Enum$GenderType.$unknown) {
        _selectedGender = null;
      }
    }
    if (user?.birthDate != null) {
      _selectedDate = DateTime.tryParse(user!.birthDate!);
    }
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return '';
    final date = DateTime.tryParse(dateStr);
    if (date == null) return '';
    return "${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}";
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _surnameController.dispose();
    _birthdayController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  void _showDatePicker() {
    AppDatePicker.show(
      context,
      initialDate: _selectedDate ?? DateTime(2000, 1, 1),
      onConfirm: (date) {
        setState(() {
          _selectedDate = date;
          _birthdayController.text =
              "${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}";
        });
      },
    );
  }

  void _onSave() {
    final request = Input$EditProfileRequest(
      email: _emailController.text,
      firstName: _firstNameController.text.isEmpty
          ? null
          : _firstNameController.text,
      lastName: _lastNameController.text.isEmpty
          ? null
          : _lastNameController.text,
      middleName: _surnameController.text.isEmpty
          ? null
          : _surnameController.text,
      phone: _phoneController.text.isEmpty ? null : _phoneController.text,
      country: _countryController.text.isEmpty ? null : _countryController.text,
      gender: _selectedGender,
      birthDate: _selectedDate?.toIso8601String().split('T')[0],
      avatarUrl: _selectedImage?.path ?? _initialAvatarUrl,
    );

    context.read<ProfileBloc>().add(ProfileUpdateRequested(request));
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is ProfileSuccess) {
          context.read<AuthBloc>().add(AuthUserUpdated(state.user));
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile updated successfully')),
          );
        } else if (state is ProfileFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: ${state.message}')),
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: AppDimensions.profileScreenPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppIconButton(
                        onPressed: () {
                          context.router.pop();
                        },
                        iconPath: 'assets/icons/arrow.svg',
                      ),
                      Text(
                        'Profile',
                        style: AppTextStyles.headline1.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                      BlocBuilder<ProfileBloc, ProfileState>(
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
                    ],
                  ),
                  const SizedBox(height: 33),
                  Center(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        _selectedImage != null
                            ? Container(
                                width: 160,
                                height: 160,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: FileImage(_selectedImage!),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              )
                            : AppAvatar(size: 160, avatarUrl: _initialAvatarUrl),
                        Positioned(
                          bottom: 0,
                          left: 122,
                          child: RoundIconButton(
                            iconPath: 'assets/icons/camera.svg',
                            size: 38,
                            iconSize: 22,
                            onPressed: _pickImage,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Personal info',
                    style: AppTextStyles.body1.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppInput(
                    controller: _firstNameController,
                    type: AppInputType.standard,
                    labelText: 'First name',
                    hintText: 'Enter your first name',
                  ),
                  const SizedBox(height: 16),
                  AppInput(
                    controller: _lastNameController,
                    type: AppInputType.standard,
                    labelText: 'Last name',
                    hintText: 'Enter your last name',
                  ),
                  const SizedBox(height: 16),
                  AppInput(
                    controller: _surnameController,
                    type: AppInputType.standard,
                    labelText: 'Surname',
                    hintText: 'Enter your surname',
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Gender',
                    style: AppTextStyles.body1.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppRadioSelector<Enum$GenderType?>(
                    value1: Enum$GenderType.MALE,
                    label1: 'Мужской',
                    value2: Enum$GenderType.FEMALE,
                    label2: 'Женский',
                    groupValue: _selectedGender,
                    onChanged: (val) {
                      setState(() => _selectedGender = val);
                    },
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Date of birth',
                    style: AppTextStyles.body1.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppInput(
                    controller: _birthdayController,
                    type: AppInputType.standard,
                    labelText: 'B-day',
                    hintText: 'Enter B-day',
                    readOnly: true,
                    onTap: _showDatePicker,
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Account info',
                    style: AppTextStyles.body1.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppInput(
                    controller: _emailController,
                    type: AppInputType.email,
                    labelText: 'Email',
                    hintText: 'Enter your email',
                  ),
                  const SizedBox(height: 16),
                  AppInput(
                    controller: _phoneController,
                    type: AppInputType.standard,
                    labelText: 'Phone number',
                    hintText: 'Enter phone number',
                  ),
                  const SizedBox(height: 16),
                  AppInput(
                    controller: _countryController,
                    type: AppInputType.standard,
                    labelText: 'Country',
                    hintText: 'Enter your country',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
