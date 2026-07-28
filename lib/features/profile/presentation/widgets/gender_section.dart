import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/contols/radio_button/app_radio_button.dart';
import 'package:social_network/graphql/generated/schema.graphql.dart';

class GenderSection extends StatelessWidget {
  final Enum$GenderType? selectedGender;
  final ValueChanged<Enum$GenderType?> onGenderChanged;

  const GenderSection({
    super.key,
    required this.selectedGender,
    required this.onGenderChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Gender',
          style: AppTextStyles.body1.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: 18),
        AppRadioSelector<Enum$GenderType?>(
          value1: Enum$GenderType.MALE,
          label1: 'Male',
          value2: Enum$GenderType.FEMALE,
          label2: 'Female',
          groupValue: selectedGender,
          onChanged: onGenderChanged,
        ),
      ],
    );
  }
}
