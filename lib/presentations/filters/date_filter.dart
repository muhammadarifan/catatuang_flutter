import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:intl/intl.dart';

class DateFilter extends HookWidget {
  const DateFilter({super.key, required this.onDateChanged});

  final void Function(DateTime) onDateChanged;

  @override
  Widget build(BuildContext context) {
    final dateState = useState(DateTime.now());

    return Row(
      spacing: 8,
      children: [
        IconButton.outlined(
          icon: Icon(Icons.arrow_left),
          onPressed: () {
            dateState.value = dateState.value.subtract(const Duration(days: 1));
            onDateChanged(dateState.value);
          },
        ),
        Expanded(
          child: Builder(
            builder: (context) {
              final formatter = DateFormat('dd MMM yyyy');
              return Container(
                alignment: .center,
                padding: const .all(4.0),
                decoration: BoxDecoration(
                  border: .all(color: Colors.grey),
                  borderRadius: .circular(10),
                ),
                child: Text(formatter.format(dateState.value)),
              );
            },
          ),
        ),
        IconButton.outlined(
          icon: Icon(Icons.arrow_right),
          onPressed: () {
            dateState.value = dateState.value.add(const Duration(days: 1));
            onDateChanged(dateState.value);
          },
        ),
      ],
    );
  }
}
