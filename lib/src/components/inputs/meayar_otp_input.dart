import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../../core/theme/meayar_theme.dart';
import '../../core/localization/meayar_localizations.dart';

/// Official MEAYAR OTP / PIN verification input.
/// Enforces LTR numeric layout so code digits flow left-to-right cleanly.
class MeayarOtpInput extends StatefulWidget {
  const MeayarOtpInput({
    super.key,
    required this.length,
    this.value = '',
    this.onChanged,
    this.onCompleted,
    this.enabled = true,
    this.isError = false,
    this.boxSize,
    this.borderRadius,
    this.semanticLabel,
  });

  final int length;
  final String value;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final bool enabled;
  final bool isError;
  /// Side of a square box. Null gives the official 48 x 56 box.
  final double? boxSize;
  final BorderRadius? borderRadius;

  /// Screen reader name of the field; defaults to "verification code".
  final String? semanticLabel;

  @override
  State<MeayarOtpInput> createState() => _MeayarOtpInputState();
}

class _MeayarOtpInputState extends State<MeayarOtpInput> {
  late TextEditingController _controller;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
    _focusNode = FocusNode();
    // Moves the current-box border on focus changes.
    _focusNode.addListener(() => setState(() {}));
  }

  @override
  void didUpdateWidget(covariant MeayarOtpInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _controller.text) {
      _controller.text = widget.value;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;
    final effectiveRadius = widget.borderRadius ?? meayar.shapes.medium;

    final currentVal = _controller.text;
    final boxWidth = widget.boxSize ?? 48.0;
    final digitStyle = typography.textXl.copyWith(fontWeight: FontWeight.w500);
    // Grows with the user's text size.
    final boxHeight = math.max(
      widget.boxSize ?? 56.0,
      MediaQuery.textScalerOf(context).scale(digitStyle.fontSize!) * digitStyle.height! + 8.0,
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: GestureDetector(
        onTap: widget.enabled ? () => _focusNode.requestFocus() : null,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Hidden native TextField capturing keystrokes
            Opacity(
              opacity: 0.0,
              // Invisible, but still the field screen readers talk to.
              alwaysIncludeSemantics: true,
              child: SizedBox(
                height: boxHeight,
                child: Semantics(
                  label: widget.semanticLabel ?? MeayarLocalizations.of(context).verificationCodeLabel,
                  child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  enabled: widget.enabled,
                  keyboardType: TextInputType.number,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  inputFormatters: [
                    // Arabic-Indic and Persian keyboards type ASCII digits.
                    TextInputFormatter.withFunction(
                      (_, value) => value.copyWith(
                        text: value.text.replaceAllMapped(
                          RegExp('[٠-٩۰-۹]'),
                          // Both blocks start on a multiple of 16.
                          (m) => '${m[0]!.codeUnitAt(0) % 16}',
                        ),
                      ),
                    ),
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(widget.length),
                  ],
                  onChanged: (val) {
                    setState(() {});
                    widget.onChanged?.call(val);
                    if (val.length == widget.length) {
                      widget.onCompleted?.call(val);
                    }
                  },
                )),
              ),
            ),

            // Visual OTP Boxes
            // Boxes shrink together when the row is narrower than the code.
            ExcludeSemantics(child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 8.0,
              children: List.generate(widget.length, (index) {
                final isCurrent = _focusNode.hasFocus && index == currentVal.length;
                final isFilled = index < currentVal.length;
                final char = isFilled ? currentVal[index] : '';

                Color borderColor;
                double borderWidth;

                if (widget.isError) {
                  borderColor = colors.borderError;
                  borderWidth = 1.5;
                } else if (isCurrent) {
                  borderColor = colors.borderFocus;
                  borderWidth = 1.5;
                } else if (isFilled) {
                  borderColor = colors.borderBrand;
                  borderWidth = 1.0;
                } else {
                  borderColor = colors.borderDefault;
                  borderWidth = 1.0;
                }

                return Flexible(
                  child: Container(
                    width: boxWidth,
                    height: boxHeight,
                    decoration: BoxDecoration(
                      color: widget.enabled ? colors.backgroundSubtle : colors.backgroundDisabled,
                      borderRadius: effectiveRadius,
                      border: Border.all(color: borderColor, width: borderWidth),
                    ),
                    alignment: Alignment.center,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        char,
                        style: digitStyle.copyWith(
                          color: widget.isError
                              ? colors.textError
                              : (widget.enabled ? colors.textPrimary : colors.textDisabled),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            )),
          ],
        ),
      ),
    );
  }
}
