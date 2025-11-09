import 'package:devlog/models/card_model.dart';
import 'package:devlog/providers/due_date_provider.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_containers/global_chip.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class DueDateUI extends StatelessWidget {
  final CardModel card;

  const DueDateUI({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    final dueDateProvider = context.watch<DueDateProvider>();

    Duration remainingTime = card.dueDate != null ? card.dueDate!.difference(DateTime.now()) : Duration.zero;

    return InkWell(
      onTap: () {
        // Handle tap (show date picker, etc.)
        dueDateProvider.showCupertinoDateTime(context, card.dueDate ?? DateTime.now(), card);
      },
      child: chip(
        card.dueDate == null
            ? "Set Due Date"
            : DateFormat('d MMM, h:mm a').format(card.dueDate!),
        bgColor: card.dueDate != null
            ? (remainingTime.isNegative
                ? Colors.redAccent
                : remainingTime.inDays >= 1
                    ? Colors.green
                    : Colors.amber)
            : AppColors.appMainColor,
        style: MyAppTextStyles.appMainTextStyles10white
        // style: card.dueDate != null ? MyAppTextStyles.appMainTextStyles10white : null,
      ),
    );
  }
}