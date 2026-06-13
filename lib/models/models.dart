// ─────────────────────────────────────────────────────────────────────────────
// models.dart  — all domain models in one file
// ─────────────────────────────────────────────────────────────────────────────

enum Language { english, arabic, russian, chinese }

extension LanguageExt on Language {
  String get label {
    switch (this) {
      case Language.english: return 'English';
      case Language.arabic: return 'العربية';
      case Language.russian: return 'Русский';
      case Language.chinese: return '中文';
    }
  }
  String get flag {
    switch (this) {
      case Language.english: return '🇬🇧';
      case Language.arabic: return '🇪🇬';
      case Language.russian: return '🇷🇺';
      case Language.chinese: return '🇨🇳';
    }
  }
  bool get isRtl => this == Language.arabic;
}

// ── Vital Sign ────────────────────────────────────────────────────────────────
class VitalSign {
  final String icon;
  final String value;
  final String unit;
  final String label;
  final VitalStatus status;

  const VitalSign({
    required this.icon,
    required this.value,
    required this.unit,
    required this.label,
    this.status = VitalStatus.normal,
  });
}

enum VitalStatus { normal, warning, critical }

// ── Patient ───────────────────────────────────────────────────────────────────
class Patient {
  final String id;
  final String name;
  final int age;
  final String gender;
  final String room;
  final String ward;
  final String diagnosis;
  final DateTime admissionDate;
  final DateTime estimatedDischarge;
  final String attendingPhysician;
  final String emergencyContact;
  final String emergencyPhone;
  final int careJourneyStage;
  final int careJourneyTotal;

  const Patient({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.room,
    required this.ward,
    required this.diagnosis,
    required this.admissionDate,
    required this.estimatedDischarge,
    required this.attendingPhysician,
    required this.emergencyContact,
    required this.emergencyPhone,
    required this.careJourneyStage,
    required this.careJourneyTotal,
  });
}

// ── Medication ────────────────────────────────────────────────────────────────
enum MedStatus { active, taken, missed }

class Medication {
  final String name;
  final String dose;
  final String schedule;
  final String time;
  final MedStatus status;

  const Medication({
    required this.name,
    required this.dose,
    required this.schedule,
    required this.time,
    required this.status,
  });
}

// ── Recovery Goal ─────────────────────────────────────────────────────────────
class RecoveryGoal {
  final String icon;
  final String title;
  final String subtitle;
  final bool done;

  const RecoveryGoal({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.done,
  });
}

// ── Visit ─────────────────────────────────────────────────────────────────────
enum VisitStatus { active, completed }

class Visit {
  final String id;
  final String date;
  final String diagnosis;
  final String doctor;
  final String doctorInitials;
  final String specialty;
  final VisitStatus status;
  final int? currentStage;
  final int? totalStages;
  final double? rating;

  const Visit({
    required this.id,
    required this.date,
    required this.diagnosis,
    required this.doctor,
    required this.doctorInitials,
    required this.specialty,
    required this.status,
    this.currentStage,
    this.totalStages,
    this.rating,
  });
}

// ── Care Stage ────────────────────────────────────────────────────────────────
enum StageStatus { completed, current, upcoming }

class CareStage {
  final String title;
  final String subtitle;
  final StageStatus status;
  final double? rating;

  const CareStage({
    required this.title,
    required this.subtitle,
    required this.status,
    this.rating,
  });
}

// ── Family Member ─────────────────────────────────────────────────────────────
enum AccessLevel { fullAccess, viewOnly }

class FamilyMember {
  final String name;
  final String initials;
  final String relation;
  final String occupation;
  final bool isActive;
  final AccessLevel accessLevel;

  const FamilyMember({
    required this.name,
    required this.initials,
    required this.relation,
    required this.occupation,
    required this.isActive,
    required this.accessLevel,
  });
}

// ── Alert ─────────────────────────────────────────────────────────────────────
enum AlertType { action, reminder, update }

class AppAlert {
  final String icon;
  final String title;
  final String subtitle;
  final String time;
  final AlertType type;
  final String? actionLabel;

  const AppAlert({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.type,
    this.actionLabel,
  });
}

// ── Report ────────────────────────────────────────────────────────────────────
class HealthReport {
  final String icon;
  final String title;
  final String source;
  final String date;

  const HealthReport({
    required this.icon,
    required this.title,
    required this.source,
    required this.date,
  });
}

// ── Suggestion ────────────────────────────────────────────────────────────────
class Suggestion {
  final int votes;
  final String text;
  final String category;

  const Suggestion({
    required this.votes,
    required this.text,
    required this.category,
  });
}

// ── Chat Message ─────────────────────────────────────────────────────────────
class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime time;

  ChatMessage({required this.text, required this.isUser, required this.time});
}

// ── Relax Item ───────────────────────────────────────────────────────────────
class LearnItem {
  final String emoji;
  final String title;
  final String subtitle;
  final String duration;

  const LearnItem({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.duration,
  });
}

class MusicItem {
  final String title;
  final String duration;
  bool isPlaying;

  MusicItem({required this.title, required this.duration, this.isPlaying = false});
}
