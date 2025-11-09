import 'package:devlog/utilities/app_colors/app_colors.dart';
import 'package:devlog/utilities/app_text_styles/my_app_text_styles.dart';
import 'package:flutter/material.dart';

class LabelDisplay extends StatelessWidget {
  final List<String> labels;
  final double spacing;
  final TextStyle labelStyle;

  const LabelDisplay({
    super.key,
    required this.labels,
    this.spacing = 4,
    this.labelStyle = const TextStyle(fontSize: 14),
  });



  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const maxWidth = 350;
        final List<Widget> visibleLabels = [];
        final List<String> hiddenLabels = [];

        double usedWidth = 0;
        double ellipsisWidth = _getTextWidth("+99", labelStyle) + spacing;

        for (var label in labels) {
          double labelWidth = _getTextWidth(label, labelStyle) + spacing;

          if (usedWidth + labelWidth + ellipsisWidth < maxWidth) {
            visibleLabels.add(_buildLabel(label));
            usedWidth += labelWidth;
          } else {
            hiddenLabels.add(label);
          }
        }

        if (hiddenLabels.isNotEmpty) {
          visibleLabels.add(
            InkWell(
              onTap: () => _showHiddenLabelsDialog(context, hiddenLabels),
              child: _buildLabel("+${hiddenLabels.length}", color: AppColors.appMainColor),
            ),
          );
        }

        return Row(children: visibleLabels);
      },
    );
  }

  double _getTextWidth(String text, TextStyle style) {
    final TextPainter painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout();
    return painter.width;
  }

  Widget _buildLabel(String text, {Color? color}) {

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      margin: const EdgeInsets.only(right: 4),
      decoration: BoxDecoration(
          color: color ?? AppColors.ligthBlue.withAlpha(200),
          borderRadius: BorderRadius.circular(4),
          border:
              Border.all(width: 1, color: color ?? AppColors.ligthBlue.withAlpha(200))),
      child: Center(
          child: Text(
        text,
        style: MyAppTextStyles.appMainTextStyles10white,
      )),
    );
  }


  void _showHiddenLabelsDialog(
      BuildContext context, List<String> hiddenLabels) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        child: Container(
          decoration: const BoxDecoration(
              color: AppColors.ligthBlue,
              borderRadius: BorderRadius.all(Radius.circular(8))),
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Centered heading text
                const Text(
                  'Remaining labels',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Divider(),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Column(
                    // alignment: WrapAlignment.center,
                    spacing: 8.0, // optional, space between chips
                    // runSpacing: 4.0,
                    children: hiddenLabels
                        .map((e) => Container(
                            decoration: BoxDecoration(
                                border: Border.all(
                                    width: 0.6,
                                    color: Colors.white.withAlpha(150)),
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(6))),
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Text(
                                e,
                                style:
                                    MyAppTextStyles.white12.copyWith(height: 1),
                              ),
                            )))
                        .toList(),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
