import 'package:material_ui/material_ui.dart';
import '../../core/icons/meayar_icons.dart';
import '../../core/localization/meayar_localizations.dart';
import '../../core/theme/meayar_theme.dart';
import '../../core/utils/content_direction.dart';
import '../../core/widgets/meayar_tap_target.dart';
import '../indicators/meayar_indicators.dart';
import '../inputs/meayar_form_field_wrapper.dart';
import '../../core/widgets/meayar_focus_ring.dart';

class MeayarFileItem {
  const MeayarFileItem({
    required this.id,
    required this.name,
    required this.sizeString,
    this.progress = 1.0,
    this.isError = false,
    this.errorMessage,
  });

  final String id;
  final String name;
  final String sizeString;
  final double progress;
  final bool isError;
  final String? errorMessage;
}

/// Official MEAYAR Attached File Row showing success, in-progress, or error states.
class MeayarAttachedFileRow extends StatelessWidget {
  const MeayarAttachedFileRow({
    super.key,
    required this.file,
    required this.onRemove,
    this.fallbackErrorMessage,
  });

  final MeayarFileItem file;
  final VoidCallback onRemove;

  /// Defaults to [MeayarLocalizations.fileUploadFailed].
  final String? fallbackErrorMessage;

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;
    final effectiveFailedText =
        fallbackErrorMessage ?? MeayarLocalizations.of(context).fileUploadFailed;

    return MeayarHitHost(child: Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: colors.backgroundSurface,
        borderRadius: const BorderRadius.all(Radius.circular(8.0)),
        border: Border.all(
          color: file.isError ? colors.borderError : colors.borderSubtle,
          width: 1.0,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 36.0,
                height: 36.0,
                decoration: BoxDecoration(
                  color: file.isError ? colors.backgroundErrorSubtle : colors.backgroundBrandSubtle,
                  borderRadius: const BorderRadius.all(Radius.circular(6.0)),
                ),
                alignment: Alignment.center,
                child: Icon(
                  MeayarIcons.document,
                  color: file.isError ? colors.textError : colors.iconBrand,
                  size: 20.0,
                ),
              ),
              const SizedBox(width: 12.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      file.name,
                      style: typography.textSmMedium.copyWith(color: colors.textPrimary),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      file.isError
                          ? isolateLtr(file.errorMessage ?? effectiveFailedText)
                          : file.sizeString,
                      textDirection: file.isError ? null : contentDirection(file.sizeString),
                      style: typography.textXs.copyWith(
                        color: file.isError ? colors.textError : colors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
              MeayarHitSlop(maxStart: 48.0, maxEnd: 48.0, child: MeayarTapTarget(child: Semantics(button: true, label: MeayarLocalizations.of(context).removeFileLabel, child: MeayarFocusRing(child: IconButton(
                icon: Icon(MeayarIcons.close, size: 16.0, color: colors.iconSecondary),
                onPressed: onRemove,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 28.0, minHeight: 28.0),
              ))))),
            ],
          ),
          if (file.progress < 1.0 && !file.isError) ...[
            const SizedBox(height: 8.0),
            MeayarProgressBar(value: file.progress, height: 4.0),
          ],
        ],
      ),
    ));
  }
}

/// Official MEAYAR File Upload & Attachment Dropzone widget.
class MeayarFileUpload extends StatelessWidget {
  const MeayarFileUpload({
    super.key,
    required this.onSelectFiles,
    this.label,
    this.isMandatory = false,
    this.dropzoneTitle,
    this.hintText,
    this.fallbackErrorMessage,
    this.files = const [],
    this.onRemoveFile,
  });

  final VoidCallback onSelectFiles;
  final String? label;
  final bool isMandatory;

  /// Texts left null come from [MeayarLocalizations].
  final String? dropzoneTitle;
  final String? hintText;
  final String? fallbackErrorMessage;
  final List<MeayarFileItem> files;
  final ValueChanged<MeayarFileItem>? onRemoveFile;

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;
    final loc = MeayarLocalizations.of(context);
    final effectiveTitle = dropzoneTitle ?? loc.fileUploadDropzoneTitle;
    final effectiveHint = hintText ?? loc.fileUploadDefaultHint;

    final uploadContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Dropzone / Select Trigger
        Semantics(button: true, child: MeayarFocusRing(borderRadius: meayar.shapes.medium, child: InkWell(
          onTap: onSelectFiles,
          borderRadius: meayar.shapes.medium,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
            decoration: BoxDecoration(
              color: colors.backgroundSubtle,
              borderRadius: meayar.shapes.medium,
              border: Border.all(
                color: colors.borderDefault,
                width: 1.5,
              ),
            ),
            child: Column(
              children: [
                Container(
                  width: 48.0,
                  height: 48.0,
                  decoration: BoxDecoration(
                    color: colors.backgroundBrandSubtle,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(MeayarIcons.upload, color: colors.iconBrand, size: 24.0),
                ),
                const SizedBox(height: 12.0),
                Text(
                  isolateLtr(effectiveTitle),
                  style: typography.textSmMedium.copyWith(color: colors.textPrimary),
                ),
                const SizedBox(height: 4.0),
                Text(
                  isolateLtr(effectiveHint),
                  style: typography.textXs.copyWith(color: colors.textTertiary),
                ),
              ],
            ),
          ),
        ))),

        // Attached Files List
        if (files.isNotEmpty) ...[
          const SizedBox(height: 12.0),
          Column(
            children: files.map((file) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: MeayarAttachedFileRow(
                  file: file,
                  fallbackErrorMessage: fallbackErrorMessage,
                  onRemove: () => onRemoveFile?.call(file),
                ),
              );
            }).toList(),
          ),
        ],
      ],
    );

    return MeayarFormFieldWrapper(
      label: label,
      isMandatory: isMandatory,
      child: uploadContent,
    );
  }
}
