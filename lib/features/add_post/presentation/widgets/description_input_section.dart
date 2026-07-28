import 'package:flutter/material.dart';
import 'package:social_network/core/enums/app_input_type.dart';
import 'package:social_network/core/ui/inputs/app_input.dart';

class DescriptionInputSection extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<bool> onValidated;

  const DescriptionInputSection({
    super.key,
    required this.controller,
    required this.onValidated,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppInput(
        controller: controller,
        type: AppInputType.standard,
        expandable: true,
        labelText: 'Post',
        hintText: 'Enter your post',
        showValidation: false,
        onValidated: onValidated,
      ),
    );
  }
}
