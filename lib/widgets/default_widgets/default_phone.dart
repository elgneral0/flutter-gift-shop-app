import 'package:flutter/material.dart';

import 'default_input.dart';

class DefaultPhone extends StatelessWidget {
  const DefaultPhone({
    super.key,
    this.controller,
    this.countryCode = '+20',
    this.countryCodes = const <String>['+20', '+966', '+971'],
    this.onCountryCodeChanged,
    this.onChanged,
  });

  final TextEditingController? controller;
  final String countryCode;
  final List<String> countryCodes;
  final ValueChanged<String?>? onCountryCodeChanged;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        SizedBox(
          width: 110,
          child: DropdownButtonFormField<String>(
            initialValue: countryCodes.contains(countryCode)
                ? countryCode
                : countryCodes.first,
            items: countryCodes
                .map(
                  (String code) => DropdownMenuItem<String>(
                    value: code,
                    child: Text(code),
                  ),
                )
                .toList(growable: false),
            onChanged: onCountryCodeChanged,
            decoration: InputDecoration(
              labelText: 'Code',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: DefaultInput(
            controller: controller,
            labelText: 'Phone',
            hintText: 'Enter phone number',
            keyboardType: TextInputType.phone,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
