import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/data/repositories/posts_repository.dart';
import 'package:social_network/core/data/repositories/s3_repository.dart';
import 'package:social_network/core/theme/app_dimensions.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/app_bars/exit_app_bar.dart';
import 'package:social_network/core/ui/buttons/icon_buttons/app_icon_button.dart';
import 'package:social_network/core/utils/show_image_action_sheet.dart';
import 'package:social_network/features/add_post/presentation/bloc/add_post_bloc.dart';
import 'package:social_network/features/add_post/presentation/controllers/add_post_controller.dart';
import 'package:social_network/features/add_post/presentation/widgets/description_input_section.dart';
import 'package:social_network/features/add_post/presentation/widgets/image_upload_section.dart';
import 'package:social_network/features/add_post/presentation/widgets/publish_button.dart';
import 'package:social_network/features/add_post/presentation/widgets/title_input_section.dart';

@RoutePage()
class AddPostScreen extends StatelessWidget {
  const AddPostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddPostBloc(
        context.read<PostsRepository>(),
        context.read<S3Repository>(),
      ),
      child: const AddPostView(),
    );
  }
}

class AddPostView extends StatefulWidget {
  const AddPostView({super.key});

  @override
  State<AddPostView> createState() => _AddPostViewState();
}

class _AddPostViewState extends State<AddPostView> {
  File? _selectedImage;
  late final AddPostControllers _controllers;

  bool _isTitleValid = false;
  bool _isDescriptionValid = false;

  @override
  void initState() {
    super.initState();
    _controllers = AddPostControllers();
  }

  @override
  void dispose() {
    _controllers.dispose();
    super.dispose();
  }

  void _onImagePicked(File? file) {
    setState(() {
      _selectedImage = file;
    });
  }

  void _onDeleteImage() {
    setState(() {
      _selectedImage = null;
    });
  }

  void _showImagePicker() {
    showImageActionSheet(
      context,
      onImagePicked: _onImagePicked,
      showDelete: _selectedImage != null,
      onDelete: _onDeleteImage,
    );
  }

  void _onPublish() {
    context.read<AddPostBloc>().add(
      AddPostSubmitted(
        title: _controllers.title.text,
        description: _controllers.description.text,
        image: _selectedImage,
      ),
    );
  }

  bool get _canPublish {
    return _isTitleValid && _isDescriptionValid && _selectedImage != null;
  }

  String _getErrorMessage(String message) {
    if (message.contains('description must be longer than or equal to')) {
      return 'Description is too short';
    } else if (message.contains('title must be shorter than or equal to')) {
      return 'Title is too long';
    }
    return message;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return BlocListener<AddPostBloc, AddPostState>(
      listener: (context, state) {
        if (state is AddPostSuccess) {
          context.router.pop(true);
        } else if (state is AddPostFailure) {
          final errorMessage = _getErrorMessage(state.message);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(errorMessage)));
        }
      },
      child: Scaffold(
        backgroundColor: colors.bgPrimary,
        appBar: ExitAppBar(
          title: 'Create post',
          actionButton: AppIconButton(
            onPressed: () => context.router.pop(),
            iconPath: 'assets/icons/cancel.svg',
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: AppDimensions.appScreenPadding,
              child: Column(
                children: [
                  ImageUploadSection(
                    selectedImage: _selectedImage,
                    onImageTap: _showImagePicker,
                  ),
                  const SizedBox(height: 24),
                  TitleInputSection(
                    controller: _controllers.title,
                    onValidated: (isValid) =>
                        setState(() => _isTitleValid = isValid),
                  ),
                  const SizedBox(height: 20),
                  DescriptionInputSection(
                    controller: _controllers.description,
                    onValidated: (isValid) =>
                        setState(() => _isDescriptionValid = isValid),
                  ),
                  const SizedBox(height: 52),
                  SizedBox(
                    width: double.infinity,
                    child: PublishButton(
                      canPublish: _canPublish,
                      onPublish: _onPublish,
                    ),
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
