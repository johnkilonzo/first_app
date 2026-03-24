import 'package:http/http.dart' as http;
import 'dart:convert';

class StudentApiService {
  final String baseUrl = "http://0.0.0.0:8000";
  
  Future<Map<String, dynamic>> predictExamScore({
    required double studyHours,
    required double selfStudyHours,
    required double onlineClassesHours,
    required double socialMediaHours,
    required double gamingHours,
    required double sleepHours,
    required double screenTimeHours,
    required int exerciseMinutes,
    required int caffeineIntakeMg,
    required int partTimeJob,
    required int upcomingDeadline,
    required String internetQuality,
    required int mentalHealthScore,
    required double focusIndex,
    required double burnoutLevel,
    required double productivityScore,
  }) async {
    final url = Uri.parse("$baseUrl/predict");
    
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "study_hours": studyHours,
        "self_study_hours": selfStudyHours,
        "online_classes_hours": onlineClassesHours,
        "social_media_hours": socialMediaHours,
        "gaming_hours": gamingHours,
        "sleep_hours": sleepHours,
        "screen_time_hours": screenTimeHours,
        "exercise_minutes": exerciseMinutes,
        "caffeine_intake_mg": caffeineIntakeMg,
        "part_time_job": partTimeJob,
        "upcoming_deadline": upcomingDeadline,
        "internet_quality": internetQuality,
        "mental_health_score": mentalHealthScore,
        "focus_index": focusIndex,
        "burnout_level": burnoutLevel,
        "productivity_score": productivityScore,
      }),
    );
    
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to get prediction: ${response.statusCode}");
    }
  }
}