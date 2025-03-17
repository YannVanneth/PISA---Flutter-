import 'package:flutter/material.dart';
import 'package:pisa/core/constants/pisa_styles.dart';

class PisaTextField extends StatefulWidget {
  final String labelText;
  final IconData? icon;
  final bool isSecret;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final Widget? suffixIcon;
  final bool obscureText;
  final String? errorText;
  final TextInputType keyboardType;
  final bool autovalidateMode;

  const PisaTextField({
    super.key,
    required this.labelText,
    this.icon,
    this.isSecret = false,
    this.controller,
    this.validator,
    this.onChanged,
    this.suffixIcon,
    this.obscureText = false,
    this.errorText,
    this.keyboardType = TextInputType.text,
    this.autovalidateMode = false,
  });

  @override
  State<PisaTextField> createState() => _PisaTextFieldState();
}

class _PisaTextFieldState extends State<PisaTextField>
    with SingleTickerProviderStateMixin {
  late FocusNode _focusNode;
  late AnimationController _animationController;
  late Animation<double> _borderAnimation;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_handleFocusChange);

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _borderAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  void _handleFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });

    if (_focusNode.hasFocus) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use widget.errorText directly for reactivity with GetX
    bool hasError = widget.errorText != null && widget.errorText!.isNotEmpty;

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: widget.controller,
              focusNode: _focusNode,
              obscureText: widget.obscureText,
              keyboardType: widget.keyboardType,
              onChanged: widget.onChanged,
              style: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).textTheme.bodyLarge?.color),
              cursorColor: AppColor.tertiaryColor,
              decoration: InputDecoration(
                hintText: widget.labelText,
                hintStyle: TextStyle(color: Colors.grey),
                fillColor: _isFocused
                    ? Theme.of(context).cardColor
                    : Theme.of(context).canvasColor,
                filled: true,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(
                    color: hasError ? Colors.red : Theme.of(context).cardColor,
                    width: 1.0,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(
                    color: hasError ? Colors.red : Colors.grey,
                    width: 1.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(
                    color: hasError ? Colors.red : AppColor.tertiaryColor,
                    width: 1.5,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: const BorderSide(
                    color: Colors.red,
                    width: 1.0,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(12.0 + _borderAnimation.value * 4),
                  borderSide: BorderSide(
                    color: Colors.red,
                    width: 1.0 + _borderAnimation.value * 0.5,
                  ),
                ),
                prefixIcon: widget.icon != null
                    ? Icon(
                        widget.icon,
                        color: hasError
                            ? Colors.red
                            : _isFocused
                                ? AppColor.tertiaryColor
                                : Colors.grey,
                      )
                    : null,
                suffixIcon: widget.suffixIcon,
              ),
            ),
            SizedBox(
              height: 20, // Fixed height for error text area
              child: widget.errorText != null && widget.errorText!.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.only(left: 16, top: 4),
                      child: Text(
                        widget.errorText!,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 12,
                        ),
                      ),
                    )
                  : null, // Empty when no error
            ),
          ],
        );
      },
    );
  }
}
