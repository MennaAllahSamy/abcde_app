import '../models/models.dart';

class MockData {
  // ── Patient ────────────────────────────────────────────────────────────────
  static final patient = Patient(
    id: 'ALM-20413',
    name: 'Ahmed Al-Rashid',
    age: 32,
    gender: 'Male',
    room: '204',
    ward: 'B',
    diagnosis: 'Acute Coronary Syndrome',
    admissionDate: _d('2026-06-11'),
    estimatedDischarge: _d('2026-06-16'),
    attendingPhysician: 'Dr. Amira Fouad',
    emergencyContact: 'Mahmoud Ibrahim',
    emergencyPhone: '+20 100 123 4567',
    careJourneyStage: 5,
    careJourneyTotal: 8,
  );

  // ── Vitals ────────────────────────────────────────────────────────────────
  static const vitals = [
    VitalSign(icon: '❤️', value: '72', unit: 'bpm', label: 'Heart Rate'),
    VitalSign(icon: '💧', value: '98', unit: '%', label: 'SpO₂'),
    VitalSign(icon: '🩺', value: '120/80', unit: '', label: 'Blood Pressure'),
    VitalSign(icon: '🌡️', value: '36.6', unit: '°C', label: 'Temperature'),
    VitalSign(icon: '🫁', value: '16', unit: '/min', label: 'Respiration'),
  ];

  // ── Medications ───────────────────────────────────────────────────────────
  static const medications = [
    Medication(
      name: 'Aspirin 81 mg',
      dose: '81 mg',
      schedule: 'Once daily · after breakfast',
      time: '2:00 PM',
      status: MedStatus.active,
    ),
    Medication(
      name: 'Atorvastatin 40 mg',
      dose: '40 mg',
      schedule: 'Once daily · evening',
      time: '9:00 PM',
      status: MedStatus.active,
    ),
    Medication(
      name: 'Clopidogrel 75 mg',
      dose: '75 mg',
      schedule: 'Once daily · morning',
      time: '9:00 AM',
      status: MedStatus.taken,
    ),
  ];

  // ── Recovery Goals ────────────────────────────────────────────────────────
  static const goals = [
    RecoveryGoal(
      icon: '🚶',
      title: 'Light walking, 10 min',
      subtitle: 'Supervised by nursing',
      done: false,
    ),
    RecoveryGoal(
      icon: '🥗',
      title: 'Low-salt lunch',
      subtitle: 'Dietary plan',
      done: true,
    ),
  ];

  // ── Visits ────────────────────────────────────────────────────────────────
  static const visits = [
    Visit(
      id: 'ALM-20413',
      date: 'Jun 11, 2026 · 08:12',
      diagnosis: 'Acute coronary syndrome — catheterization',
      doctor: 'Dr. Amira Fouad',
      doctorInitials: 'AF',
      specialty: 'Cardiology · CCU',
      status: VisitStatus.active,
      currentStage: 5,
      totalStages: 8,
    ),
    Visit(
      id: 'ALM-19801',
      date: 'Feb 14, 2026',
      diagnosis: 'Hypertension follow-up',
      doctor: 'Dr. Hassan Saad',
      doctorInitials: 'HS',
      specialty: 'Cardiology',
      status: VisitStatus.completed,
      rating: 4.6,
    ),
    Visit(
      id: 'ALM-19200',
      date: 'Nov 3, 2025',
      diagnosis: 'Routine cardiac check-up',
      doctor: 'Dr. Amira Fouad',
      doctorInitials: 'AF',
      specialty: 'Cardiology',
      status: VisitStatus.completed,
      rating: 5.0,
    ),
  ];

  // ── Care Journey Stages ───────────────────────────────────────────────────
  static const stages = [
    CareStage(title: 'Arrival & Registration', subtitle: 'Jun 11, 08:00', status: StageStatus.completed, rating: 4.8),
    CareStage(title: 'Triage Assessment', subtitle: 'Jun 11, 08:15', status: StageStatus.completed, rating: 4.9),
    CareStage(title: 'Diagnosis & Imaging', subtitle: 'Jun 11, 08:30', status: StageStatus.completed, rating: 5.0),
    CareStage(title: 'Catheterization', subtitle: 'Jun 11, 10:00', status: StageStatus.completed, rating: 4.7),
    CareStage(title: 'Recovery & Monitoring', subtitle: 'In progress', status: StageStatus.current),
    CareStage(title: 'Treatment & Medication', subtitle: 'Upcoming', status: StageStatus.upcoming),
    CareStage(title: 'Physiotherapy', subtitle: 'Upcoming', status: StageStatus.upcoming),
    CareStage(title: 'Discharge Planning', subtitle: 'Jun 16, 2026', status: StageStatus.upcoming),
  ];

  // ── Family Members ────────────────────────────────────────────────────────
  static const familyMembers = [
    FamilyMember(
      name: 'Mahmoud Ibrahim',
      initials: 'MI',
      relation: 'Son',
      occupation: 'Account Manager',
      isActive: true,
      accessLevel: AccessLevel.fullAccess,
    ),
    FamilyMember(
      name: 'Samia Ibrahim',
      initials: 'SI',
      relation: 'Spouse',
      occupation: '',
      isActive: true,
      accessLevel: AccessLevel.viewOnly,
    ),
  ];

  // ── Alerts ────────────────────────────────────────────────────────────────
  static const alerts = [
    AppAlert(
      icon: '💊',
      title: 'Medication due: Aspirin 81 mg',
      subtitle: 'Take after lunch with water',
      time: '2:00 PM',
      type: AlertType.action,
      actionLabel: 'Mark Taken',
    ),
    AppAlert(
      icon: '⭐',
      title: 'Rate your Diagnosis stage',
      subtitle: 'Your feedback helps us improve',
      time: 'Now',
      type: AlertType.action,
      actionLabel: 'Rate Now',
    ),
    AppAlert(
      icon: '✅',
      title: 'Clopidogrel 75 mg taken',
      subtitle: 'Marked at 9:05 AM ✓',
      time: '9:05 AM',
      type: AlertType.reminder,
    ),
    AppAlert(
      icon: '🫀',
      title: 'Catheterization completed',
      subtitle: 'Moved to Recovery & Monitoring',
      time: '10:40',
      type: AlertType.update,
    ),
    AppAlert(
      icon: '📅',
      title: 'Follow-up appointment set',
      subtitle: 'Cardiology · in 7 days, 11:00 AM',
      time: '11:15',
      type: AlertType.update,
    ),
    AppAlert(
      icon: '👨‍👩‍👧',
      title: 'Family member joined',
      subtitle: 'Samia Ibrahim now follows your care',
      time: '09:30',
      type: AlertType.update,
    ),
  ];

  // ── Health Reports ────────────────────────────────────────────────────────
  static const healthReports = [
    HealthReport(
      icon: '🫀',
      title: 'Catheterization Procedure Report',
      source: 'Cardiology',
      date: 'Jun 11, 2026 11:20',
    ),
    HealthReport(
      icon: '🩸',
      title: 'Cardiac Enzymes & Blood Panel',
      source: 'Laboratory',
      date: 'Jun 11, 2026 08:55',
    ),
    HealthReport(
      icon: '📊',
      title: 'ECG Report',
      source: 'Emergency',
      date: 'Jun 11, 2026 08:30',
    ),
  ];

  // ── Suggestions ───────────────────────────────────────────────────────────
  static const suggestions = [
    Suggestion(votes: 42, text: 'More seating in the outpatient waiting area', category: 'Facilities'),
    Suggestion(votes: 31, text: 'Add Arabic audio guidance in the app', category: 'Mobile App'),
    Suggestion(votes: 27, text: 'Clearer signage to the radiology department', category: 'Facilities'),
  ];

  // ── Learn Items ───────────────────────────────────────────────────────────
  static const learnItems = [
    LearnItem(
      emoji: '❤️',
      title: 'Understanding Coronary Catheterization',
      subtitle: 'What was done and why',
      duration: '3:24',
    ),
    LearnItem(
      emoji: '🏃',
      title: 'Life After a Cardiac Event',
      subtitle: 'Recovery, habits, and warning signs',
      duration: '5:10',
    ),
    LearnItem(
      emoji: '💊',
      title: 'Taking Your Medication Safely',
      subtitle: 'Doses, timing, and what to avoid',
      duration: '4:02',
    ),
  ];

  // ── Med adherence data (Mon–Sun) ─────────────────────────────────────────
  static const adherenceData = [1.0, 1.0, 1.0, 1.0, 0.0, 1.0, 1.0]; // 1=taken, 0=missed

  // Helper to create const DateTime
  static const _d = _DateHelper.parse;
}

class _DateHelper {
  static DateTime parse(String s) {
    final p = s.split('-');
    return DateTime(int.parse(p[0]), int.parse(p[1]), int.parse(p[2]));
  }
}
