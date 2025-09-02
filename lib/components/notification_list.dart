import 'package:flutter/material.dart';

class NotificationList extends StatelessWidget {
  final List<String> options;
  final Function(String) onSelect;

  const NotificationList({
    super.key,
    required this.options,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: options
          .map(
            (opt) => Card(
              child: ListTile(
                title: Text(opt),
                onTap: () => onSelect(opt),
              ),
            ),
          )
          .toList(),
    );
  }
}
