import 'package:flutter/material.dart';
import 'package:fieldflow/screens/widgets/overview_card.dart';
import 'package:fieldflow/screens/widgets/datacards.dart';

class TodayView extends StatefulWidget {
  const TodayView({super.key});

  @override
  State<TodayView> createState() => TodayViewState();
}

class TodayViewState extends State<TodayView> {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: Icon(Icons.today),
      title: Text("Today"),
      forceMaterialTransparency: true,
    ),
    body: Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 10, vertical: 10),
      child: Column(
        children: [
          // placeholder for active order
          Row(children: [Expanded(child: DatacardSmall())]),
          Row(children: [Expanded(child: DatacardSuperSmallButton())]),
          Row(
            children: [
              Expanded(
                child: DatacardSuperSmallBigtext(
                  heading: "Test Heading",
                  subheading: "Test Subheading",
                  bigText: "A\$1000.00",
                ),
              ),
            ],
          ),
          // placeholder for day overview
          Row(children: [Expanded(child: OverviewCard())]),
        ],
      ),
    ),
  );
}
