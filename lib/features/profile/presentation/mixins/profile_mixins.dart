import 'dart:io';

import 'package:social_network/graphql/generated/schema.graphql.dart';

mixin ProfileFormMixin {
  Enum$GenderType? selectedGender;
  DateTime? selectedDate;
  File? selectedImage;
  String? initialAvatarUrl;

  String formatDate(String? dateStr) {
    if (dateStr == null) return '';
    final date = DateTime.tryParse(dateStr);
    if (date == null) return '';
    return "${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}";
  }

  void updateDate(DateTime date) {
    selectedDate = date;
  }

  void updateImage(File? file) {
    selectedImage = file;
  }

  void deletePhoto() {
    selectedImage = null;
    initialAvatarUrl = null;
  }

  void updateGender(Enum$GenderType? gender) {
    selectedGender = gender;
  }
}
