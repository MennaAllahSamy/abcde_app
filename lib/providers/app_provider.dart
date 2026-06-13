import 'package:flutter/material.dart';
import '../models/models.dart';
import '../data/mock_data.dart';

class AppProvider extends ChangeNotifier {
  // ── Language ───────────────────────────────────────────────────────────────
  Language _language = Language.english;
  Language get language => _language;

  void setLanguage(Language lang) {
    _language = lang;
    notifyListeners();
  }

  // ── Auth ───────────────────────────────────────────────────────────────────
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  void login() {
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }

  // ── Patient Data ───────────────────────────────────────────────────────────
  Patient get patient => MockData.patient;
  List<VitalSign> get vitals => MockData.vitals;
  List<Medication> get medications => List.from(MockData.medications);
  List<RecoveryGoal> get goals => List.from(MockData.goals);
  List<Visit> get visits => List.from(MockData.visits);
  List<CareStage> get stages => List.from(MockData.stages);
  List<FamilyMember> get familyMembers => List.from(MockData.familyMembers);
  List<AppAlert> get alerts => List.from(MockData.alerts);
  List<HealthReport> get healthReports => List.from(MockData.healthReports);
  List<Suggestion> get suggestions => List.from(MockData.suggestions);
  List<LearnItem> get learnItems => List.from(MockData.learnItems);

  // ── AI Chat ────────────────────────────────────────────────────────────────
  final List<ChatMessage> _chatMessages = [
    ChatMessage(
      text: "Hello Ahmed. I'm your AI Health Advisor — here to help you understand your condition and recovery. What would you like to know?",
      isUser: false,
      time: DateTime.now().subtract(const Duration(minutes: 2)),
    ),
  ];
  List<ChatMessage> get chatMessages => List.unmodifiable(_chatMessages);

  bool _isAiTyping = false;
  bool get isAiTyping => _isAiTyping;

  void sendMessage(String text) {
    _chatMessages.add(ChatMessage(text: text, isUser: true, time: DateTime.now()));
    _isAiTyping = true;
    notifyListeners();

    // Simulate AI response
    Future.delayed(const Duration(milliseconds: 1500), () {
      _chatMessages.add(ChatMessage(
        text: _getAiResponse(text),
        isUser: false,
        time: DateTime.now(),
      ));
      _isAiTyping = false;
      notifyListeners();
    });
  }

  String _getAiResponse(String question) {
    final q = question.toLowerCase();
    if (q.contains('diagnosis') || q.contains('mean') || q.contains('condition')) {
      return "Acute Coronary Syndrome (ACS) means that the blood flow to part of your heart was suddenly reduced or blocked. "
          "The catheterization procedure successfully reopened the narrowed artery and restored normal blood flow. "
          "You're now in the recovery phase — your vitals are stable and improving. 🫀";
    } else if (q.contains('eat') || q.contains('food') || q.contains('diet')) {
      return "For now, you're on a low-salt, heart-healthy diet. Avoid salty, fried, or processed foods. "
          "Your care team will gradually advance your diet as you recover. "
          "Full normal eating is usually possible within a few days after a cardiac procedure. 🥗";
    } else if (q.contains('medication') || q.contains('medicine') || q.contains('aspirin')) {
      return "You're currently on three medications:\n\n"
          "• Aspirin 81mg — prevents blood clots\n"
          "• Atorvastatin 40mg — lowers cholesterol\n"
          "• Clopidogrel 75mg — prevents platelets from sticking\n\n"
          "Take them exactly as scheduled. Never skip a dose without consulting Dr. Fouad. 💊";
    } else if (q.contains('walk') || q.contains('exercise') || q.contains('move')) {
      return "Light walking is encouraged — starting with supervised 10-minute walks on the ward. "
          "Movement helps prevent blood clots and speeds up your recovery. "
          "Your physiotherapy plan will gradually increase activity over the coming days. 🚶";
    } else {
      return "That's a great question, Ahmed. Your care team at Alamein Model Hospital is monitoring you closely. "
          "I recommend discussing this with Dr. Amira Fouad during her next visit. "
          "Is there anything specific about your recovery or medications I can help clarify?";
    }
  }

  // ── Treatment Progress ─────────────────────────────────────────────────────
  double get medicationAdherence => 0.92;
  Map<String, double> get recoveryProgress => {
    'Medication on time': 0.92,
    'Daily walking target': 0.60,
    'Low-salt diet': 1.00,
    'Hydration': 0.80,
  };

  // ── Feedback Ratings ───────────────────────────────────────────────────────
  final Map<String, double> _stageRatings = {
    'Arrival & Registration': 0,
    'Triage Assessment': 0,
    'Diagnosis': 0,
    'Catheterization': 0,
  };
  double _overallRating = 0;

  Map<String, double> get stageRatings => Map.unmodifiable(_stageRatings);
  double get overallRating => _overallRating;

  void setStageRating(String stage, double rating) {
    _stageRatings[stage] = rating;
    notifyListeners();
  }

  void setOverallRating(double rating) {
    _overallRating = rating;
    notifyListeners();
  }

  // ── Playing Music ──────────────────────────────────────────────────────────
  String? _playingTrack;
  String? get playingTrack => _playingTrack;

  void playTrack(String track) {
    _playingTrack = _playingTrack == track ? null : track;
    notifyListeners();
  }

  // ── Emergency Alert ────────────────────────────────────────────────────────
  bool _alertSent = false;
  bool get alertSent => _alertSent;

  void sendEmergencyAlert() {
    _alertSent = true;
    notifyListeners();
    Future.delayed(const Duration(seconds: 3), () {
      _alertSent = false;
      notifyListeners();
    });
  }
}
