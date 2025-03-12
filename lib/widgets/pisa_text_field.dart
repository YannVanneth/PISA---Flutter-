import 'package:flutter/material.dart';
import 'package:pisa/core/constants/pisa_styles.dart';

class PisaTextField extends StatefulWidget {
  final String labelText;
  final IconData? icon;
  final bool isSecret;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;

  const PisaTextField({
    super.key,
    required this.labelText,
    this.icon,
    this.isSecret = false,
    this.controller,
    this.validator,
    this.onChanged,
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

  @override
  void initState() {
    super.initState();
    _isSecret = widget.isSecret;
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
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: TextFormField(
            controller: widget.controller,
            focusNode: _focusNode,
            obscureText: _isSecret,
            validator: widget.validator,
            onChanged: widget.onChanged,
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
                  color: Colors.grey.shade300,
                  width: 1.0,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: BorderSide(
                  color: Colors.grey.shade300,
                  width: 1.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(12.0 + _borderAnimation.value * 4),
                borderSide: BorderSide(
                  color: AppColor.tertiaryColor,
                  width: 1.0 + _borderAnimation.value * 0.5,
                ),
              ),
              prefixIcon: widget.icon != null
                  ? Icon(
                      widget.icon,
                      color: _isFocused
                          ? AppColor.tertiaryColor
                          : Colors.grey.shade600,
                    )
                  : null,
              suffixIcon: widget.isSecret
                  ? IconButton(
                      icon: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder:
                            (Widget child, Animation<double> animation) {
                          return ScaleTransition(
                            scale: animation,
                            child: child,
                          );
                        },
                        child: Icon(
                          _isSecret ? Icons.visibility : Icons.visibility_off,
                          key: ValueKey<bool>(_isSecret),
                          color: _isFocused
                              ? AppColor.tertiaryColor
                              : Colors.grey.shade600,
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          _isSecret = !_isSecret;
                        });
                      },
                    )
                  : null,
            ),
          ),
        );
      },
    );
  }
}
