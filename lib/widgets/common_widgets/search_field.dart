import 'package:flutter/material.dart';

import '../default_widgets/default_input.dart';

class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
    this.hintText = 'Search',
    this.readOnly = false,
    this.onTap,
    this.onChanged,
  });

  final String hintText;
  final bool readOnly;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return DefaultInput(
      hintText: hintText,
      prefixIcon: const Icon(Icons.search),
      readOnly: readOnly,
      onTap: onTap,
      onChanged: onChanged,
    );
  }
}
