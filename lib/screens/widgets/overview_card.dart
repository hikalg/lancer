import 'package:flutter/material.dart';
import 'package:fieldflow/misc.dart';
import 'package:fieldflow/screens/widgets/datacards.dart';

class OverviewCard extends StatefulWidget {
  const OverviewCard({super.key});

  @override
  State<OverviewCard> createState() => OverviewCardState();
}

class OverviewCardState extends State<OverviewCard> {
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 12.5, vertical: 12.5),
      child: Column(
        mainAxisSize: .min,
        children: [
          Row(
            // start greeting text
            children: [
              Text(
                "${getTimeGreeting(DateTime.now())}, Everest",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight(1000)),
              ),
            ],
          ),

          // end greeting text
          Padding(
            padding: .symmetric(vertical: 5, horizontal: 5),
            child: Column(
              mainAxisSize: .min,
              mainAxisAlignment: .start,
              // mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text("Orders completed"),
                    const Spacer(),
                    Text("8 of 20", style: TextStyle(fontSize: 20)),
                  ],
                ),
                Padding(
                  padding: .symmetric(vertical: 10),
                  child: LinearProgressIndicator(value: 8 / 20),
                ),
                Row(
                  children: [
                    Text("Orders tomorrow"),
                    const Spacer(),
                    Text("8", style: TextStyle(fontSize: 20),)

                  ],
                )
              ],
            ),
          ),

          // Padding(
          //   padding: .symmetric(vertical: 5, horizontal: 5),
          //   child: Column(
          //     mainAxisSize: .min,
          //     children: [
          //       Row(children: [Text("Active order")]),
          //       const DatacardSmall(),
          //     ],
          //   ),
          // ),
        ],
      ),
    ),
  );
}
