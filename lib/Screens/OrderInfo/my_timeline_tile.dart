import 'package:bricksnmix/Screens/OrderInfo/event_card.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:timeline_tile/timeline_tile.dart';

class MyTimeLineTile extends StatelessWidget {
  final bool isFirst;
  final bool isLast;
  final bool isPast;
  final eventCard;
  const MyTimeLineTile({
    super.key,
    required this.isFirst,
    required this.isLast,
    required this.isPast,
    required this.eventCard,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      child: TimelineTile(
        isFirst: isFirst,
        isLast: isLast,
        beforeLineStyle: LineStyle(
            color: isPast ? Appcolors.forestGreen : Appcolors.greenWithOpacity),
        indicatorStyle: IndicatorStyle(
          width: 30,
          color: isPast ? Appcolors.forestGreen : Appcolors.lightGreen,
          iconStyle: IconStyle(
            iconData: Icons.done,
            color: isPast ? Appcolors.white : Appcolors.greenWithShades,
            fontSize: 18,
          ),
        ),
        endChild: EventCard(isPast: isPast, text: eventCard),
      ),
    );
  }
}
