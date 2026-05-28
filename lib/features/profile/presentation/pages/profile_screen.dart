import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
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
  int _selectedGender = 1;
  DateTime _selectedDate = DateTime(2000, 1, 1);

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _surnameController = TextEditingController();
    _birthdayController = TextEditingController();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _surnameController.dispose();
    _birthdayController.dispose();
    super.dispose();
  }

  void _showDatePicker() {
    AppDatePicker.show(
      context,
      initialDate: _selectedDate,
      onConfirm: (date) {
        setState(() {
          _selectedDate = date;
          // Форматируем дату для отображения в инпуте
          _birthdayController.text =
              "${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}";
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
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
                    AppTextButton(onPressed: () {}, label: 'Done'),
                  ],
                ),
                const SizedBox(height: 33),
                Center(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const AppAvatar(size: 160),
                      Positioned(
                        bottom: 0,
                        left: 122,
                        child: RoundIconButton(
                          iconPath: 'assets/icons/camera.svg',
                          size: 38,
                          iconSize: 22,
                          onPressed: () {},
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
                AppRadioSelector<int>(
                  value1: 1,
                  label1: 'Мужской',
                  value2: 2,
                  label2: 'Женский',
                  groupValue: _selectedGender,
                  onChanged: (val) {
                    if (val != null) {
                      setState(() => _selectedGender = val);
                    }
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
                AppInput(type: AppInputType.email),
                const SizedBox(height: 16),
                AppInput(
                  type: AppInputType.standard,
                  labelText: 'Phone number',
                  hintText: 'Enter phone number',
                ),
                const SizedBox(height: 16),
                AppInput(
                  type: AppInputType.standard,
                  labelText: 'Country',
                  hintText: 'Enter your country',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
