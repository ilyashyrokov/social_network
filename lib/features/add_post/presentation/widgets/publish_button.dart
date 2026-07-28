import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/ui/buttons/elevated_buttons/large_button.dart';
import 'package:social_network/features/add_post/presentation/bloc/add_post_bloc.dart';

class PublishButton extends StatelessWidget {
  final bool canPublish;
  final VoidCallback onPublish;

  const PublishButton({
    super.key,
    required this.canPublish,
    required this.onPublish,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddPostBloc, AddPostState>(
      builder: (context, state) {
        final isLoading = state is AddPostInProgress;

        return LargeButton(
          label: 'Publish',
          isLoading: isLoading,
          onPressed: (isLoading || !canPublish) ? null : onPublish,
        );
      },
    );
  }
}
