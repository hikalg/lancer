String? getTimeGreeting(DateTime datetime) {
  String greeting = "Hello";

  if (datetime.hour >= 5 && datetime.hour < 10) {
    greeting = "Good morning";
  }
  else if (datetime.hour >= 11 && datetime.hour < 17) {
    greeting = "Good afternoon";
  }
  else if (datetime.hour >= 17 && datetime.hour < 20) {
    greeting = "Good evening";
  }
  else if ((datetime.hour >= 20 && datetime.hour <= 23) || (datetime.hour >= 0 && datetime.hour < 5)) {
    greeting = "Good work";
  }

  return greeting;
}