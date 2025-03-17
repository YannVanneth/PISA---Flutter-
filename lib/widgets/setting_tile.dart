import 'package:flutter/material.dart';
import 'package:pisa/core/constants/pisa_styles.dart';

class SettingTile extends StatefulWidget {
  final List<String>? list;
  final String? initialSelectedItem;
  final String? title;
  final IconData? icon;
  final Function(String)? onSelectionChanged; // Added callback

  const SettingTile({
    super.key,
    this.list,
    this.initialSelectedItem,
    this.title,
    this.icon,
    this.onSelectionChanged,
  });

  @override
  State<SettingTile> createState() => _SettingTileState();
}

class _SettingTileState extends State<SettingTile> {
  late String _selectedItem;

  @override
  void initState() {
    super.initState();
    _selectedItem = widget.initialSelectedItem ??
        (widget.list?.isNotEmpty ?? false ? widget.list![0] : '');
  }

  @override
  Widget build(BuildContext context) {
    if (widget.list == null || widget.list!.isEmpty) {
      return SizedBox(
        height: 65,
        child: const Center(child: Text('No items available')),
      );
    }

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 65,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade300,
            width: 0.5,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          children: [
            Icon(
              widget.icon ?? Icons.settings,
              color: AppColor.secondaryColor,
            ),
            const SizedBox(width: 10),
            Text(
              widget.title ?? 'Setting',
              style: TextStyle(
                color: isDarkMode ? Colors.white : AppColor.textSecondaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            Theme(
              data: Theme.of(context).copyWith(
                canvasColor: isDarkMode ? Colors.black : Colors.white,
              ),
              child: DropdownButton<String>(
                value: _selectedItem,
                icon: Icon(
                  Icons.arrow_drop_down,
                  color: isDarkMode ? Colors.white70 : Colors.grey.shade700,
                ),
                items: widget.list!.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(
                      value,
                      style: TextStyle(
                        color: isDarkMode
                            ? Colors.white
                            : AppColor.textSecondaryColor,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    setState(() {
                      _selectedItem = newValue;
                      // Call the callback when selection changes
                      if (widget.onSelectionChanged != null) {
                        widget.onSelectionChanged!(newValue);
                      }
                    });
                  }
                },
                underline: const SizedBox(),
                dropdownColor: isDarkMode ? Colors.black : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
