import 'package:flutter/material.dart';

class AddPostControllers {
  late final TextEditingController title;
  late final TextEditingController description;

  AddPostControllers() {
    title = TextEditingController();
    description = TextEditingController();
  }

  void dispose() {
    title.dispose();
    description.dispose();
  }

  void clear() {
    title.clear();
    description.clear();
  }
}
