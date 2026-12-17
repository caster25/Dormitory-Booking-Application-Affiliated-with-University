import 'package:dorm_app/core/l10n/dorm_labels.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class DormTextField extends StatelessWidget {
  const DormTextField({
    super.key,
    required this.label,
    required this.controller,
    this.isNumber = false,
    this.maxLines = 1,
  });

  final String label;
  final TextEditingController controller;
  final bool isNumber;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) return l10n.validateRequired(label);
          if (isNumber && int.tryParse(value) == null) return l10n.validateNumber;
          return null;
        },
      ),
    );
  }
}

class DormTypeDropdown extends StatelessWidget {
  const DormTypeDropdown.room({
    super.key,
    required this.value,
    required this.onChanged,
  }) : isRoom = true;

  const DormTypeDropdown.dorm({
    super.key,
    required this.value,
    required this.onChanged,
  }) : isRoom = false;

  final bool isRoom;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final values = isRoom ? DormValues.roomTypes : DormValues.dormTypes;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String>(
        initialValue: values.contains(value) ? value : null,
        decoration: InputDecoration(
          labelText: isRoom ? l10n.labelRoomType : l10n.labelDormType,
          border: const OutlineInputBorder(),
        ),
        items: [
          for (final v in values)
            DropdownMenuItem(
              value: v,
              child: Text(isRoom ? l10n.roomTypeName(v) : l10n.dormTypeName(v)),
            ),
        ],
        onChanged: onChanged,
        validator: (v) => v == null || v.isEmpty
            ? (isRoom ? l10n.validateSelectRoomType : l10n.validateSelectDormType)
            : null,
      ),
    );
  }
}
