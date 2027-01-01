import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_dimensions.dart';

/// The application's text input. Works on its own or inside a [Form].
///
/// The [label] sits above the field. Leave it out only where the [hint] and
/// [prefixIcon] make the purpose clear, such as search. Set [obscureText] for
/// passwords; a button to show the text is added automatically.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.label,
    this.controller,
    this.hint,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.obscureText = false,
    this.enabled = true,
    this.maxLines = 1,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.validator,
    this.onChanged,
    this.onSubmitted,
  }) : assert(label != null || hint != null, 'Add a label or a hint.'),
       assert(
         !obscureText || maxLines == 1,
         'Obscured fields must be single-line.',
       );

  final String? label;
  final TextEditingController? controller;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final IconData? prefixIcon;
  final bool obscureText;
  final bool enabled;
  final int maxLines;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _isRevealed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final label = widget.label;
    final prefixIcon = widget.prefixIcon;

    final field = TextFormField(
      controller: widget.controller,
      obscureText: widget.obscureText && !_isRevealed,
      enabled: widget.enabled,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: widget.enabled ? null : theme.disabledColor,
      ),
      maxLines: widget.maxLines,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      autofillHints: widget.autofillHints,
      validator: widget.validator,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onSubmitted,
      decoration: InputDecoration(
        hintText: widget.hint,
        helperText: widget.helperText,
        errorText: widget.errorText,
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
        suffixIcon: widget.obscureText
            ? IconButton(
                onPressed: () => setState(() => _isRevealed = !_isRevealed),
                tooltip: _isRevealed ? 'Hide text' : 'Show text',
                icon: Icon(
                  _isRevealed ? Icons.visibility_off : Icons.visibility,
                ),
              )
            : null,
      ),
    );

    if (label == null) return field;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.sm,
      children: [
        // Screen readers get the label from the field itself.
        ExcludeSemantics(
          child: Text(label, style: theme.textTheme.titleSmall),
        ),
        Semantics(container: true, label: label, child: field),
      ],
    );
  }
}
