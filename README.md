# ABCDE Digital Patient-Centered Care
### Alamein Model Hospital — Mobile App

A Flutter implementation of the patient portal prototype for Alamein Model Hospital, New Alamein City, Egypt.

---

## Screens

| Tab / Route | Screen | Description |
|---|---|---|
| Onboarding | Language Select + 3 slides | 4-language picker (EN / AR / RU / ZH), animated intro |
| Login | Patient login | Tab: ID+Password or QR scan |
| Home (tab 0) | Dashboard | Vitals, quick actions, emergency alert |
| Visits (tab 1) | My Visits | Active visit progress, completed history, book appointment |
| AI Advisor (tab 2) | Chat | Keyword-aware AI health assistant with quick replies |
| Family (tab 3) | Family Access | Add/manage family members, toggle privacy per section |
| Relax (tab 4) | Learn & Relax | Educational videos, health games, relaxing music |
| /care-journey | Care Journey | 8-stage ABCDE timeline |
| /treatment | Treatment Plan | Medications, goals, adherence chart, recovery progress |
| /reports | Reports | Health reports & financial statements |
| /feedback | Rate & Feedback | Per-stage star ratings + comment |
| /profile | Profile | Patient info, language, logout |
| /alerts | Alerts | Action items, reminders, updates |
| /diagnosis | Diagnosis | Current diagnosis explanation |
| /development | Development | Submit & upvote improvement suggestions |

---

## Quick Setup

### Prerequisites
- Flutter SDK ≥ 3.2.0 ([install guide](https://docs.flutter.dev/get-started/install))
- Android Studio / Xcode (for device emulation)
- A connected device or emulator

### Steps

```bash
# 1. Unzip and enter the project folder
cd abcde_patient_app

# 2. Fetch dependencies
flutter pub get

# 3. Run on a connected device or emulator
flutter run

# 4. (Optional) Build release APK for Android
flutter build apk --release
```

### Demo Login
- **Patient ID:** `ALM-20413`
- **Password:** `password123`

Any non-empty input also works in the mock — the app uses simulated auth.

---

## AI Health Advisor — Mock vs. Real API

By default the AI Advisor uses **keyword-based mock responses** (no API key needed).

To wire it to the real Anthropic API:

1. Add your API key to the environment (never hardcode it):
   ```bash
   export ANTHROPIC_API_KEY=sk-ant-...
   ```

2. In `lib/providers/app_provider.dart`, replace `_generateAiResponse()` with an `http.post` call to `https://api.anthropic.com/v1/messages`.

3. Add the `http` package to `pubspec.yaml`:
   ```yaml
   http: ^1.2.0
   ```

---

## Architecture

```
lib/
├── main.dart                  # Entry point
├── theme/
│   ├── app_colors.dart        # Color tokens + gradients
│   └── app_theme.dart         # Material 3 ThemeData
├── models/
│   └── models.dart            # All domain models
├── data/
│   └── mock_data.dart         # Static demo dataset
├── providers/
│   └── app_provider.dart      # ChangeNotifier — single source of truth
├── navigation/
│   └── app_router.dart        # GoRouter config
├── widgets/
│   ├── glass_card.dart        # Glassmorphism card + solid card
│   └── common_widgets.dart    # Shared UI components
└── screens/
    ├── onboarding/
    ├── auth/
    ├── main/
    ├── home/
    ├── visits/
    ├── ai_advisor/
    ├── family/
    ├── relax/
    ├── care_journey/
    ├── treatment/
    ├── reports/
    ├── feedback/
    ├── profile/
    ├── alerts/
    ├── diagnosis/
    └── development/
```

**Stack:** Provider · GoRouter · Google Fonts (Inter) · flutter_animate · fl_chart

---

## RTL / Multilingual

The `Language` enum has an `isRtl` getter (Arabic = true). To activate full RTL layout, wrap the root widget in `Directionality(textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr, ...)` driven by `AppProvider.currentLanguage`.

---

*Built for Alamein Model Hospital — Alamein International University Healthcare IT Project*
