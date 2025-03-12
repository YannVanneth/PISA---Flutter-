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
  late bool _isSecret;
  late FocusNode _focusNode;
  late AnimationController _animationController;
  late Animation<double> _borderAnimation;
  bool _isFocused = false;
  String? _errorText;
  bool _hasBeenTouched = false;

  @override
  void initState() {
    super.initState();
    _isSecret = widget.isSecret;
    _focusNode = FocusNode();
    _focusNode.addListener(_handleFocusChange);
    _errorText = widget.errorText;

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

      // Validate when field loses focus if it's been touched
      if (!_focusNode.hasFocus && _hasBeenTouched && widget.validator != null) {
        _errorText = widget.validator!(widget.controller?.text);
      }
    });

    if (_focusNode.hasFocus) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  @override
  void didUpdateWidget(PisaTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update error text if provided from parent
    if (widget.errorText != oldWidget.errorText) {
      setState(() {
        _errorText = widget.errorText;
      });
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
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 8),
              child: TextFormField(
                controller: widget.controller,
                focusNode: _focusNode,
                obscureText: widget.obscureText || _isSecret,
                keyboardType: widget.keyboardType,
                validator: (value) {
                  if (widget.validator != null) {
                    setState(() {
                      _errorText = widget.validator!(value);
                    });
                    return _errorText;
                  }
                  return null;
                },
                onChanged: (value) {
                  setState(() {
                    _hasBeenTouched = true;
                    if (widget.autovalidateMode && widget.validator != null) {
                      _errorText = widget.validator!(value);
                    }
                  });
                  if (widget.onChanged != null) {
                    widget.onChanged!(value);
                  }
                },
                style: const TextStyle(fontSize: 16),
                cursorColor: AppColor.tertiaryColor,
                decoration: InputDecoration(
                  hintText: widget.labelText,
                  fillColor: _isFocused ? Colors.white : Colors.grey.shade50,
                  filled: true,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(
                      color: _errorText != null
                          ? Colors.red
                          : Colors.grey.shade300,
                      width: 1.0,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(
                      color: _errorText != null
                          ? Colors.red
                          : Colors.grey.shade300,
                      width: 1.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                        12.0 + _borderAnimation.value * 4),
                    borderSide: BorderSide(
                      color: _errorText != null
                          ? Colors.red
                          : AppColor.tertiaryColor,
                      width: 1.0 + _borderAnimation.value * 0.5,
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
                    borderRadius: BorderRadius.circular(
                        12.0 + _borderAnimation.value * 4),
                    borderSide: BorderSide(
                      color: Colors.red,
                      width: 1.0 + _borderAnimation.value * 0.5,
                    ),
                  ),
                  errorStyle: const TextStyle(
                    color: Colors.red,
                    fontSize: 12,
                  ),
                  prefixIcon: widget.icon != null
                      ? Icon(
                          widget.icon,
                          color: _errorText != null
                              ? Colors.red
                              : (_isFocused
                                  ? AppColor.tertiaryColor
                                  : Colors.grey.shade600),
                        )
                      : null,
                  suffixIcon: widget.suffixIcon ??
                      (widget.isSecret
                          ? IconButton(
                              icon: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 300),
                                transitionBuilder: (Widget child,
                                    Animation<double> animation) {
                                  return ScaleTransition(
                                    scale: animation,
                                    child: child,
                                  );
                                },
                                child: Icon(
                                  _isSecret
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                  key: ValueKey<bool>(_isSecret),
                                  color: _errorText != null
                                      ? Colors.red
                                      : (_isFocused
                                          ? AppColor.tertiaryColor
                                          : Colors.grey.shade600),
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  _isSecret = !_isSecret;
                                });
                              },
                            )
                          : null),
                ),
              ),
            ),
            if (_errorText != null)
              Padding(
                padding: const EdgeInsets.only(left: 16, top: 4),
                child: Text(
                  _errorText!,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
