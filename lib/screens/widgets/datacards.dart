import 'package:flutter/material.dart';
import 'package:lancer/screens/second/order_details_view.dart';

class DatacardSmall extends StatefulWidget {
  const DatacardSmall({super.key});

  @override
  State<DatacardSmall> createState() => DatacardSmallState();
}

class DatacardSuperSmallButton extends StatefulWidget {
  const DatacardSuperSmallButton({super.key});

  @override
  State<StatefulWidget> createState() => DatacardSuperSmallButtonState();
}

class DatacardSuperSmallBigtext extends StatefulWidget {
  final String heading;
  final String subheading;
  final String bigText;

  const DatacardSuperSmallBigtext({super.key, required this.heading, required this.subheading, required this.bigText});

  @override
  State<DatacardSuperSmallBigtext> createState() => DatacardSuperSmallBigtextState();
}

class DatacardSmallState extends State<DatacardSmall> {
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: .symmetric(horizontal: 15, vertical: 15),
      child: Column(
        mainAxisSize: .min,
        children: [
          Column(
            mainAxisAlignment: .start,
            mainAxisSize: .min,
            children: [
              Row(
                children: [
                  Text(
                    "Some Random Delivery Point",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
              Row(children: [Text("1 Castlereagh St, Sydney")]),
            ],
          ),

          // item/price summary
          Padding(
            padding: .symmetric(vertical: 5),
            child: Row(
              children: [
                Text("8 items", style: TextStyle(fontSize: 18)),
                const Spacer(),
                Text(
                  "\$300.00",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight(800)),
                ),
              ],
            ),
          ),

          // buttons
          Padding(
            padding: .symmetric(vertical: 3),
            child: Row(
              children: [
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.navigation),
                  label: Text("Directions"),
                ),
                const Spacer(),
                FilledButton.icon(
                  onPressed: () {},
                  label: Text("Complete"),
                  icon: Icon(Icons.check),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class DatacardSuperSmallButtonState extends State<StatefulWidget> {
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: .symmetric(horizontal: 10, vertical: 10),
      child: Column(
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    "MQ School of Computing",
                    style: TextStyle(fontWeight: FontWeight(1000)),
                  ),
                  Text("8 units, \$300.00"),
                ],
              ),

              const Spacer(),
              Padding(
                padding: .symmetric(horizontal: 5),
                child: OutlinedButton(
                  onPressed: () {},
                  child: FittedBox(
                    fit: BoxFit.fitWidth,
                    child: Icon(Icons.navigation, size: 25),
                  ),
                ),
              ),
              Padding(
                padding: .symmetric(horizontal: 5),
                child: FilledButton(
                  onPressed: () {},
                  child: FittedBox(
                    fit: .fitWidth,
                    child: Icon(Icons.check, size: 25),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class DatacardSuperSmallBigtextState extends State<DatacardSuperSmallBigtext> {
  
  late String heading;
  late String subheading;
  late String bigText;

  @override void initState() {
    // TODO: implement initState
    super.initState();
    heading = widget.heading;
    subheading = widget.subheading;
    bigText = widget.bigText;
  }

  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      onTap: () {Navigator.of(context).push(MaterialPageRoute(builder: (context) => const OrderDetailsView()));},
      borderRadius: BorderRadius.all(Radius.circular(10)),
      child: Padding(
        padding: .symmetric(horizontal:15, vertical: 15),
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      heading,
                      overflow: .ellipsis,
                      maxLines: 1,
                      style: TextStyle(fontWeight: FontWeight(1000)),
                    ),
                    Text(subheading, overflow: .ellipsis, maxLines: 1),
                  ],
                ),

                const Spacer(),
                Padding(
                  padding: .symmetric(horizontal: 5),
                  child: Text(bigText, style: TextStyle(fontSize: 20)),
                ),
                Padding(
                  padding: .symmetric(horizontal: 5),
                  child: Icon(Icons.chevron_right_rounded),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
