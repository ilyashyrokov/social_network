import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:social_network/core/data/repositories/posts_repository.dart';
import 'package:social_network/core/data/repositories/s3_repository.dart';
import 'package:social_network/core/enums/app_input_type.dart';
import 'package:social_network/core/theme/app_dimensions.dart';
import 'package:social_network/core/theme/app_text_styles.dart';
import 'package:social_network/core/theme/app_theme_colors.dart';
import 'package:social_network/core/ui/app_bars/exit_app_bar.dart';
import 'package:social_network/core/ui/buttons/elevated_buttons/large_button.dart';
import 'package:social_network/core/ui/buttons/icon_buttons/app_icon_button.dart';
import 'package:social_network/core/ui/inputs/app_input.dart';
import 'package:social_network/core/utils/show_image_action_sheet.dart';
import 'package:social_network/features/add_post/presentation/bloc/add_post_bloc.dart';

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
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  bool _isTitleValid = false;
  bool _isDescriptionValid = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _onPublish() {
    context.read<AddPostBloc>().add(
      AddPostSubmitted(
        title: _titleController.text,
        description: _descriptionController.text,
        image: _selectedImage,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocListener<AddPostBloc, AddPostState>(
      listener: (context, state) {
        if (state is AddPostSuccess) {
          context.router.pop(true);
        } else if (state is AddPostFailure) {
          final message =
              state.message.contains(
                'description must be longer than or equal to 40 characters',
              )
              ? 'Description is too short'
              : state.message;
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(message)));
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
                  GestureDetector(
                    onTap: () {
                      showImageActionSheet(
                        context,
                        onImagePicked: (file) {
                          setState(() {
                            _selectedImage = file;
                          });
                        },
                        showDelete: _selectedImage != null,
                        onDelete: () {
                          setState(() {
                            _selectedImage = null;
                          });
                        },
                      );
                    },
                    child: DottedBorder(
                      options: RoundedRectDottedBorderOptions(
                        dashPattern: [10, 5],
                        strokeWidth: 1.5,
                        color: colors.borderDefault,
                        radius: Radius.circular(27),
                      ),
                      child: Container(
                        height: 166,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: isDark
                              ? colors.bgTertiary
                              : colors.bgSecondary,
                          image: _selectedImage != null
                              ? DecorationImage(
                                  image: FileImage(_selectedImage!),
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                        child: _selectedImage == null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    'assets/icons/cloud.svg',
                                    colorFilter: ColorFilter.mode(
                                      colors.iconPrimary,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Upload your photo here',
                                    style: AppTextStyles.body3.copyWith(
                                      color: colors.textPrimary,
                                    ),
                                  ),
                                ],
                              )
                            : null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  AppInput(
                    controller: _titleController,
                    type: AppInputType.standard,
                    labelText: 'Title',
                    hintText: 'Enter title of post',
                    showValidation: false,
                    onValidated: (isValid) =>
                        setState(() => _isTitleValid = isValid),
                  ),
                  const SizedBox(height: 20),
                  SingleChildScrollView(
                    child: AppInput(
                      controller: _descriptionController,
                      type: AppInputType.standard,
                      expandable: true,
                      labelText: 'Post',
                      hintText: 'Enter your post',
                      showValidation: false,
                      onValidated: (isValid) =>
                          setState(() => _isDescriptionValid = isValid),
                    ),
                  ),
                  const SizedBox(height: 52),
                  BlocBuilder<AddPostBloc, AddPostState>(
                    builder: (context, state) {
                      final isLoading = state is AddPostInProgress;
                      final canPublish =
                          _isTitleValid &&
                          _isDescriptionValid &&
                          _selectedImage != null;
                      return LargeButton(
                        label: 'Publish',
                        isLoading: isLoading,
                        onPressed: (isLoading || !canPublish)
                            ? null
                            : _onPublish,
                      );
                    },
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
