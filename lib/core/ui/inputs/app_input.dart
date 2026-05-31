import 'package:flutter/material.dart';
import 'package:social_network/core/enums/app_input_type.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/utils/app_input_suffix_button.dart';
import 'package:social_network/core/utils/app_input_validation_result.dart';

part '../../utils/input_validate.dart';

class AppInput extends StatefulWidget {
  final AppInputType type;
  final TextEditingController? controller;
  final TextEditingController? compareController;
  final String? initialValue;
  final String? hintText;
  final String? labelText;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final Function(bool)? onValidated;
  final bool autoValidate;
  final bool showValidation;
  final bool required;
  final bool expandable;
  final FocusNode? focusNode;
  final bool disabled;
  final bool readOnly;
  final VoidCallback? onTap;
  final double? width;

  const AppInput({
    super.key,
    required this.type,
    this.controller,
    this.compareController,
    this.initialValue,
    this.hintText,
    this.labelText,
    this.onChanged,
    this.onSubmitted,
    this.onValidated,
    this.autoValidate = false,
    this.required = true,
    this.focusNode,
    this.disabled = false,
    this.readOnly = false,
    this.onTap,
    this.width,
    this.showValidation = true,
    this.expandable = false,
  });

  @override
  State<AppInput> createState() => _AppInputState();
}

class _AppInputState extends State<AppInput> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  String? _errorText;
  bool isValid = false;
  bool _isObscured = true;
  bool _wasTouched = false;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.controller ?? TextEditingController(text: widget.initialValue);
    _focusNode = widget.focusNode ?? FocusNode();

    _focusNode.addListener(_onFocusChange);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      inputValidate(showError: false);
    });
  }

  @override
  void didUpdateWidget(covariant AppInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.showValidation != widget.showValidation) {
      _validate(showError: false);
    }
  }

  void _onFocusChange() {
    if (!_focusNode.hasFocus) {
      _wasTouched = true;
      validate();
    }
    setState(() {});
  }

  @override
  void dispose() {
    if (widget.controller == null) _controller.dispose();
    if (widget.focusNode == null) _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final bool isPassword =
        widget.type == AppInputType.password ||
        widget.type == AppInputType.passwordConfirm;

    final bool isFilled = _controller.text.isNotEmpty;

    final bool isCorrect = widget.showValidation && isValid && isFilled;

    final bool showSuccess = isCorrect && !isPassword;

    final Color mainTextColor;
    if (widget.disabled) {
      mainTextColor = colors.textDisabled;
    } else if (_errorText != null) {
      mainTextColor = colors.textNegative;
    } else if (isCorrect) {
      mainTextColor = colors.textPositive;
    } else {
      mainTextColor = colors.textPrimary;
    }

    final Color stateColor;
    if (widget.disabled) {
      stateColor = colors.textTertiary;
    } else if (_errorText != null) {
      stateColor = colors.textNegative;
    } else if (isCorrect) {
      stateColor = colors.textPositive;
    } else if (_focusNode.hasFocus || isFilled) {
      stateColor = colors.textPrimary;
    } else {
      stateColor = colors.borderDisabled;
    }

    return SizedBox(
      width: widget.width ?? double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.labelText != null || _getDefaultLabel().isNotEmpty)
            Text(
              widget.labelText ?? _getDefaultLabel(),
              style: AppTextStyles.headline2.copyWith(color: stateColor),
            ),
          TextField(
            controller: _controller,
            focusNode: _focusNode,
            enabled: !widget.disabled,
            readOnly: widget.readOnly,
            onTap: widget.onTap,
            obscureText: isPassword ? _isObscured : false,
            obscuringCharacter: '*',
            cursorColor: colors.textPrimary,
            keyboardType: _getKeyboardType(),
            style: AppTextStyles.body5.copyWith(color: mainTextColor),
            onChanged: (value) {
              widget.onChanged?.call(value);
              _validate(showError: isPassword || _wasTouched);
            },
            maxLines: widget.expandable ? null : 1,
            minLines: widget.expandable ? 1 : null,
            onSubmitted: widget.onSubmitted,
            decoration: InputDecoration(
              hintText: widget.hintText ?? _getDefaultHint(),
              labelText: null,
              floatingLabelBehavior: FloatingLabelBehavior.never,
              errorText: null,
              isDense: true,
              contentPadding: const EdgeInsets.only(top: 12, bottom: 16),
              hintStyle: AppTextStyles.body5.copyWith(
                color: colors.textTertiary,
              ),
              disabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: colors.textTertiary),
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: stateColor, width: 1.5),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: stateColor, width: 1.5),
              ),
              suffixIcon: AppInputSuffixIcon(
                disabled: widget.disabled,
                isPassword: isPassword,
                isObscured: _isObscured,
                showSuccess: showSuccess,
                color: stateColor,
                onToggleVisibility: () {
                  setState(() {
                    _isObscured = !_isObscured;
                  });
                },
              ),
              suffixIconConstraints: const BoxConstraints(
                minHeight: 20,
                minWidth: 20,
              ),
            ),
          ),
          if (_errorText != null && !widget.disabled)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                _errorText!,
                style: AppTextStyles.caption1.copyWith(
                  color: colors.textNegative,
                  height: 1.0,
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _getDefaultLabel() {
    switch (widget.type) {
      case AppInputType.email:
        return 'E-mail';
      case AppInputType.password:
        return 'Password';
      case AppInputType.phone:
        return 'Phone number';
      case AppInputType.passwordConfirm:
        return 'Password again';
      case AppInputType.standard:
        return '';
    }
  }

  String _getDefaultHint() {
    switch (widget.type) {
      case AppInputType.email:
        return 'Enter your e-mail';
      case AppInputType.password:
        return 'Enter your password';
      case AppInputType.phone:
        return 'Enter your phone number';
      case AppInputType.passwordConfirm:
        return 'Enter your password again';
      case AppInputType.standard:
        return '';
    }
  }

  TextInputType _getKeyboardType() {
    switch (widget.type) {
      case AppInputType.email:
        return TextInputType.emailAddress;
      case AppInputType.phone:
        return TextInputType.phone;
      case AppInputType.password:
      case AppInputType.passwordConfirm:
      case AppInputType.standard:
        return TextInputType.text;
    }
  }
}
