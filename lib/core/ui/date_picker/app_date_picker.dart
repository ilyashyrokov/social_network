import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';

class AppDatePicker extends StatefulWidget {
  final DateTime initialDate;
  final Function(DateTime) onConfirm;

  const AppDatePicker({
    super.key,
    required this.initialDate,
    required this.onConfirm,
  });

  @override
  State<AppDatePicker> createState() => _AppDatePickerState();

  static void show(
    BuildContext context, {
    required DateTime initialDate,
    required Function(DateTime) onConfirm,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => AppDatePicker(
        initialDate: initialDate,
        onConfirm: onConfirm,
      ),
    );
  }
}

class _AppDatePickerState extends State<AppDatePicker> {
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: colors.bgPrimary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Text(
                  'Pick the date of your birth',
                  style: AppTextStyles.body5.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
                SizedBox(
                  height: 200,
                  child: CupertinoTheme(
                    data: CupertinoThemeData(
                      textTheme: CupertinoTextThemeData(
                        dateTimePickerTextStyle: AppTextStyles.title3.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                    child: CupertinoDatePicker(
                      mode: CupertinoDatePickerMode.date,
                      initialDateTime: widget.initialDate,
                      maximumYear: DateTime.now().year,
                      onDateTimeChanged: (DateTime newDate) {
                        setState(() {
                          _selectedDate = newDate;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: colors.bgPrimary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                _PickerButton(
                  text: 'Confirm',
                  textColor: colors.textPositive,
                  onPressed: () {
                    widget.onConfirm(_selectedDate);
                    Navigator.pop(context);
                  },
                ),
                Divider(
                  height: 1,
                  thickness: 1,
                  color: colors.bgSecondary,
                ),
                _PickerButton(
                  text: 'Cancel',
                  textColor: colors.textNegative,
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PickerButton extends StatelessWidget {
  final String text;
  final Color textColor;
  final VoidCallback onPressed;

  const _PickerButton({
    required this.text,
    required this.textColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: const EdgeInsets.symmetric(vertical: 16),
      onPressed: onPressed,
      child: Center(
        child: Text(
          text,
          style: AppTextStyles.headline1.copyWith(
            color: textColor,
          ),
        ),
      ),
    );
  }
}
