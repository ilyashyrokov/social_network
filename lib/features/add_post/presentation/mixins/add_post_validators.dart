mixin AddPostValidators {
  bool isValidTitle(String title) {
    return title.trim().isNotEmpty && title.length >= 3;
  }

  bool isValidDescription(String description) {
    return description.trim().isNotEmpty && description.length >= 10;
  }

  bool canPublish({
    required String title,
    required String description,
    required bool isImageSelected,
  }) {
    return isValidTitle(title) &&
        isValidDescription(description) &&
        isImageSelected;
  }
}
