import 'package:flutter/material.dart';

class PhoneInput extends StatelessWidget {
  final String countryCode;
  final ValueChanged<String> onCountryChanged;
  final ValueChanged<String> onPhoneChanged;

  const PhoneInput({
    super.key,
    required this.countryCode,
    required this.onCountryChanged,
    required this.onPhoneChanged,
  });

  @override
  Widget build(BuildContext context) {
    const items = <DropdownMenuItem<String>>[
      DropdownMenuItem(value: 'AZ +994', child: Text('AZ +994')),
      DropdownMenuItem(value: 'TR +90', child: Text('TR +90')),
      DropdownMenuItem(value: 'RU +7', child: Text('RU +7')),
      DropdownMenuItem(value: 'GE +995', child: Text('GE +995')),
      DropdownMenuItem(value: 'KZ +7', child: Text('KZ +7')),
      DropdownMenuItem(value: 'UA +380', child: Text('UA +380')),
      DropdownMenuItem(value: 'US +1', child: Text('US +1')),
      DropdownMenuItem(value: 'DE +49', child: Text('DE +49')),
      DropdownMenuItem(value: 'UK +44', child: Text('UK +44')),
      DropdownMenuItem(value: 'FR +33', child: Text('FR +33')),
    ];

    final values = items.map((e) => e.value).toSet();
    final safeValue = values.contains(countryCode) ? countryCode : null;

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFE6E6E6)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: safeValue,
              items: items,
              onChanged: (v) {
                if (v != null) onCountryChanged(v);
              },
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: TextField(
            keyboardType: TextInputType.phone,
            onChanged: onPhoneChanged,
            decoration: InputDecoration(
              hintText: '234 45 67',
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:
                    const BorderSide(color: Color(0xFF949EFF), width: 1.4),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
