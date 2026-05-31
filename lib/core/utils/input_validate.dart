part of '../ui/inputs/app_input.dart';

extension AppInputValidation on _AppInputState {
  void validate({bool showError = true}) => _validate(showError: showError);

  void inputValidate({bool showError = true}) =>
      _validate(showError: showError);

  void _validate({bool showError = true}) {
    if (widget.disabled) return;

    final result = AppInputValidator.validate(
      type: widget.type,
      value: _controller.text,
      required: widget.required,
      compareController: widget.compareController,
    );

    setState(() {
      isValid = result.isValid;
      if (widget.showValidation && (showError || _wasTouched)) {
        _errorText = result.errorText;
      } else {
        _errorText = null;
      }
    });

    widget.onValidated?.call(result.isValid);
  }
}
