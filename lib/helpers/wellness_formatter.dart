class WellnessFormatter {
  static String summarize(Map<String, dynamic> data) {
    final moods = data["moods"] ?? [];
    final sleep = data["sleep"] ?? [];
    final screen = data["screen"] ?? [];
    final assessments = data["assessments"] ?? [];

    String moodTrend = moods.isEmpty
        ? "No mood data recorded."
        : "Recent mood trend: ${moods.map((m) => m['emoji']).join(' → ')}.";

    String sleepAvg = sleep.isEmpty
        ? "No sleep data recorded."
        : "Average sleep: ${(sleep.map((s) => s['hours']).reduce((a, b) => a + b) / sleep.length).toStringAsFixed(1)} hours.";

    String screenAvg = screen.isEmpty
        ? "No screen data recorded."
        : "Average screen time: ${(screen.map((s) => s['hours']).reduce((a, b) => a + b) / screen.length).toStringAsFixed(1)} hrs/day.";

    String assessSummary = assessments.isEmpty
        ? "No assessments done."
        : "Latest assessment (${assessments.first['type']}): score ${assessments.first['score']}.";

    return "$moodTrend\n$sleepAvg\n$screenAvg\n$assessSummary\n";
  }
}
