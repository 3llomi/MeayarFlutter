import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart' show SemanticsRole;
import 'package:flutter/services.dart';
import '../../core/localization/meayar_localizations.dart';
import '../inputs/meayar_form_field_wrapper.dart';
import 'meayar_controls.dart';

/// One option of a [MeayarCheckboxGroup] or [MeayarRadioGroup].
class MeayarChoice<T> {
  const MeayarChoice({
    required this.value,
    required this.label,
    this.description,
    this.enabled = true,
  });

  final T value;
  final String label;
  final String? description;
  final bool enabled;
}

/// Official MEAYAR group of checkboxes under one label.
class MeayarCheckboxGroup<T> extends StatelessWidget {
  const MeayarCheckboxGroup({
    super.key,
    required this.choices,
    required this.values,
    required this.onChanged,
    this.label,
    this.isMandatory = false,
    this.helperText,
    this.errorMessage,
    this.isError = false,
    this.enabled = true,
    this.orientation = Axis.vertical,
    this.validator,
    this.onSaved,
  });

  final List<MeayarChoice<T>> choices;

  /// The checked values.
  final Set<T> values;

  /// Receives a new set; [values] is not modified.
  final ValueChanged<Set<T>> onChanged;

  final String? label;
  final bool isMandatory;
  final String? helperText;
  final String? errorMessage;
  final bool isError;
  final bool enabled;

  /// [Axis.horizontal] wraps onto more lines when needed.
  final Axis orientation;

  /// Validates [values] inside an enclosing [Form]. The returned message is
  /// shown under the group unless [errorMessage] is set.
  ///
  /// The selection is owned by the caller: [FormState.reset] clears the message
  /// but does not change [values].
  final FormFieldValidator<Set<T>>? validator;

  /// Receives [values] on [FormState.save].
  final FormFieldSetter<Set<T>>? onSaved;

  @override
  Widget build(BuildContext context) {
    return FormField<Set<T>>(
      enabled: enabled,
      validator: validator == null ? null : (_) => validator!(values),
      onSaved: onSaved == null ? null : (_) => onSaved!(values),
      builder: (field) {
        final message = errorMessage?.isNotEmpty == true ? errorMessage : field.errorText;
        final invalid = isError || message != null;
        return _Group(
          label: label,
          isMandatory: isMandatory,
          helperText: helperText,
          errorMessage: message,
          isError: invalid,
          enabled: enabled,
          orientation: orientation,
          children: [
            for (final choice in choices)
              MeayarCheckbox(
                value: values.contains(choice.value),
                enabled: enabled && choice.enabled,
                isError: invalid,
                label: choice.label,
                description: choice.description,
                onChanged: (checked) {
                  final next = {...values};
                  checked ? next.add(choice.value) : next.remove(choice.value);
                  onChanged(next);
                  field.didChange(next);
                },
              ),
          ],
        );
      },
    );
  }
}

/// Official MEAYAR group of mutually exclusive radio buttons.
///
/// Tab enters the group on the selected option; arrow keys move and select,
/// following the reading direction.
class MeayarRadioGroup<T> extends StatefulWidget {
  const MeayarRadioGroup({
    super.key,
    required this.choices,
    required this.groupValue,
    required this.onChanged,
    this.label,
    this.isMandatory = false,
    this.helperText,
    this.errorMessage,
    this.isError = false,
    this.enabled = true,
    this.orientation = Axis.vertical,
    this.validator,
    this.onSaved,
  });

  final List<MeayarChoice<T>> choices;
  final T? groupValue;
  final ValueChanged<T> onChanged;
  final String? label;
  final bool isMandatory;
  final String? helperText;
  final String? errorMessage;
  final bool isError;
  final bool enabled;

  /// [Axis.horizontal] wraps onto more lines when needed.
  final Axis orientation;

  /// Validates [groupValue] inside an enclosing [Form]. The returned message is
  /// shown under the group unless [errorMessage] is set.
  ///
  /// The selection is owned by the caller: [FormState.reset] clears the message
  /// but does not change [groupValue].
  final FormFieldValidator<T>? validator;

  /// Receives [groupValue] on [FormState.save].
  final FormFieldSetter<T>? onSaved;

  @override
  State<MeayarRadioGroup<T>> createState() => _MeayarRadioGroupState<T>();
}

class _MeayarRadioGroupState<T> extends State<MeayarRadioGroup<T>> {
  final _nodes = <FocusNode>[];

  @override
  void dispose() {
    for (final node in _nodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _select(T value, FormFieldState<T> field) {
    widget.onChanged(value);
    field.didChange(value);
  }

  KeyEventResult _handleKey(int index, KeyEvent event, FormFieldState<T> field) {
    if (event is KeyUpEvent) return KeyEventResult.ignored;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final key = event.logicalKey;
    final int step;
    if (key == LogicalKeyboardKey.arrowDown ||
        key == (rtl ? LogicalKeyboardKey.arrowLeft : LogicalKeyboardKey.arrowRight)) {
      step = 1;
    } else if (key == LogicalKeyboardKey.arrowUp ||
        key == (rtl ? LogicalKeyboardKey.arrowRight : LogicalKeyboardKey.arrowLeft)) {
      step = -1;
    } else {
      return KeyEventResult.ignored;
    }
    final choices = widget.choices;
    var next = index;
    do {
      next = (next + step) % choices.length;
    } while (!choices[next].enabled && next != index);
    _nodes[next].descendants.firstWhere((node) => node.canRequestFocus).requestFocus();
    _select(choices[next].value, field);
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final choices = widget.choices;
    while (_nodes.length < choices.length) {
      _nodes.add(FocusNode(canRequestFocus: false, skipTraversal: true));
    }
    return FormField<T>(
      enabled: widget.enabled,
      validator: widget.validator == null ? null : (_) => widget.validator!(widget.groupValue),
      onSaved: widget.onSaved == null ? null : (_) => widget.onSaved!(widget.groupValue),
      builder: (field) {
        final message =
            widget.errorMessage?.isNotEmpty == true ? widget.errorMessage : field.errorText;
        final invalid = widget.isError || message != null;
        var tabStop = choices.indexWhere((c) => c.enabled && c.value == widget.groupValue);
        if (tabStop < 0) tabStop = choices.indexWhere((c) => c.enabled);
        return _Group(
          role: SemanticsRole.radioGroup,
          label: widget.label,
          isMandatory: widget.isMandatory,
          helperText: widget.helperText,
          errorMessage: message,
          isError: invalid,
          enabled: widget.enabled,
          orientation: widget.orientation,
          children: [
            for (final (index, choice) in choices.indexed)
              Focus(
                focusNode: _nodes[index],
                includeSemantics: false,
                onKeyEvent: (_, event) => _handleKey(index, event, field),
                child: ExcludeFocusTraversal(
                  excluding: index != tabStop,
                  child: MeayarRadio<T>(
                    value: choice.value,
                    groupValue: widget.groupValue,
                    enabled: widget.enabled && choice.enabled,
                    isError: invalid,
                    label: choice.label,
                    description: choice.description,
                    onChanged: (value) => _select(value, field),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({
    this.role,
    required this.label,
    required this.isMandatory,
    required this.helperText,
    required this.errorMessage,
    required this.isError,
    required this.enabled,
    required this.orientation,
    required this.children,
  });

  final SemanticsRole? role;
  final String? label;
  final bool isMandatory;
  final String? helperText;
  final String? errorMessage;
  final bool isError;
  final bool enabled;
  final Axis orientation;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      explicitChildNodes: true,
      role: role,
      label: label != null && isMandatory
          ? '$label, ${MeayarLocalizations.of(context).requiredLabel}'
          : label,
      child: MeayarFormFieldWrapper(
        label: label,
        isMandatory: isMandatory,
        helperText: helperText,
        errorMessage: errorMessage,
        isError: isError,
        enabled: enabled,
        labelledByChild: true,
        child: orientation == Axis.vertical
            ? Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8.0,
                children: children,
              )
            : Wrap(spacing: 8.0, runSpacing: 8.0, children: children),
      ),
    );
  }
}
