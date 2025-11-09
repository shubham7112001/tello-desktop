import 'package:devlog/globals/global.dart';
import 'package:devlog/models/card_model.dart';
import 'package:devlog/providers/activation_time_provider.dart';
import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_containers/global_chip.dart';
import 'package:devlog/utilities/utils/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ActivationTimeUi extends StatelessWidget {
  final int index;
  final CardModel card;

  ActivationTimeUi({super.key, required this.index, required this.card});
   
  late ActivationTimeProvider activationTimeProvider;

  @override
  Widget build(BuildContext context) {
     activationTimeProvider = context.watch<ActivationTimeProvider>();
    int? val;

    if (index == 0 && card.status == AppGlobals.status[1]) {
      val = activationTimeProvider.currWorkingTime;
    }

    val ??= card.totalWorkingTime ?? 0;

    return chip(
      "Activation Time: ${HelperFunction.formatWorkingHours(val)}",
      bgColor: AppColors.ligthBlue.withAlpha(30),
    );
  }
}
