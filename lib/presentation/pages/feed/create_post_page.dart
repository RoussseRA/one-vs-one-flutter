import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/theme/app_colors.dart';
import '../../cubits/feed/feed_cubit.dart';
import '../../cubits/feed/feed_state.dart';
import '../../widgets/design_system/buttons/app_button.dart';
import '../../widgets/design_system/inputs/app_text_field.dart';
import '../../widgets/design_system/typography/app_text_widgets.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});
  @override State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  final _captionCtrl = TextEditingController();
  String? _mediaPath;
  final _picker     = ImagePicker();

  @override void dispose() { _captionCtrl.dispose(); super.dispose(); }

  Future<void> _pickImage() async {
    final img = await _picker.pickImage(source: ImageSource.gallery);
    if (img != null) setState(() => _mediaPath = img.path);
  }

  void _submit() {
    context.read<FeedCubit>().createPost(
      caption: _captionCtrl.text.trim().isEmpty ? null : _captionCtrl.text.trim(),
      mediaPath: _mediaPath,
      type: _mediaPath != null ? 'image' : 'text',
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<FeedCubit, FeedState>(
      listener: (ctx, state) { if (state.isLoaded) Navigator.of(ctx).pop(); },
      child: Scaffold(
        appBar: AppBar(title: const TextTitleMedium('Nueva publicación')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 200, width: double.infinity,
                decoration: BoxDecoration(color: AppColors.neutral100, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.neutral300)),
                child: _mediaPath != null
                    ? ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.file(File(_mediaPath!), fit: BoxFit.cover))
                    : const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Icon(Icons.add_photo_alternate_outlined, size: 48, color: AppColors.neutral400),
                        SizedBox(height: 8),
                        TextBodyMedium('Toca para añadir foto o video'),
                      ]),
              ),
            ),
            const SizedBox(height: 16),
            AppTextField(controller: _captionCtrl, label: 'Descripción', hint: '¿Qué quieres compartir?', maxLines: 4, textInputAction: TextInputAction.newline),
            const SizedBox(height: 24),
            BlocBuilder<FeedCubit, FeedState>(
              builder: (_, s) => AppButton(text: 'Publicar', isLoading: s.isLoading, onPressed: _submit),
            ),
          ]),
        ),
      ),
    );
  }
}
