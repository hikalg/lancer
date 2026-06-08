import 'package:flutter/material.dart';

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
    body: Text("Today View Placeholder"),
  );
}
