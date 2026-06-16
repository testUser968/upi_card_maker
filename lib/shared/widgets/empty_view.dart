import 'package:flutter/material.dart';
import 'package:upi_card_maker/shared/widgets/empty_state_view.dart';

class EmptyView extends StatelessWidget {
  final String message;
  final IconData icon;
  final Widget? action;

  const EmptyView({
    super.key,
    required this.message,
    this.icon = Icons.inbox_outlined,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return EmptyStateView(
      message: message,
      icon: icon,
      description: null,
    );
  }
}
