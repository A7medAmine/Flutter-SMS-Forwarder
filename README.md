# SMS Forward Pro

Automatically forward incoming SMS messages to Telegram, Email, or another SIM card based on customizable rules.

## Architecture

- **Clean Architecture + MVVM** with feature-first folder structure
- **State Management**: Riverpod
- **Routing**: GoRouter with shell navigation (5 tabs: Dashboard, Rules, History, Settings, About)
- **Database**: Drift (SQLite ORM) with SQLCipher full-database encryption
- **Android only**: Min SDK 26, Target SDK 35

## Database Encryption

The entire SQLite database is encrypted with SQLCipher (AES-256).

- **Key generation**: At first launch, a 64-character hex key (256-bit) is randomly generated.
- **Key storage**: The key is stored in Android Keystore via `flutter_secure_storage` (encrypted at the OS level).
- **Never hardcoded**: The key is never stored in source code, config files, or shared preferences.
- **Key file**: `lib/core/database/app_database.dart` — `_generateAndStoreKey()` function.

## Foreground Service Choice

We use **native Android platform channels** (MethodChannel) instead of `flutter_background_service` package. Rationale:

- More reliable "survives swipe-away" behavior by controlling the service lifecycle directly
- Full control over the notification channel and service type (`FOREGROUND_SERVICE_DATA_SYNC`)
- No dependency on third-party background service packages that may have version compatibility issues
- Boot receiver (`BootReceiver.kt`) restarts the service on device reboot if it was running
- This approach is the same strategy used by WhatsApp, Telegram, and other mission-critical messaging apps

## Phase 1 — Complete

- ✅ Flutter project scaffolded with clean architecture
- ✅ Drift database schema (all 7 tables: settings, rules, forward_queue, message_history, event_logs, cached_contacts, message_templates)
- ✅ DAO classes for all tables
- ✅ SQLCipher encrypted database with auto-generated key
- ✅ SmsReceiver (Android BroadcastReceiver for SMS_RECEIVED)
- ✅ BootReceiver (restarts service after reboot)
- ✅ SmsForwardService (Android foreground service with notification)
- ✅ Platform channel bridge (Dart <-> Kotlin)
- ✅ PermissionsRepository (SMS, Notifications, Battery Optimization)
- ✅ Forwarder interface + 3 stub implementations (SMS, Telegram, Email)
- ✅ Dashboard screen (full, matching Stitch design with real data)
- ✅ Navigation shells for Rules, History, Settings, About
- ✅ GoRouter with 5-tab bottom navigation
- ✅ App theme matching Stitch design system (Inter font, M3 colors, spacing)
- ✅ Android manifest with all required permissions

## Phase 2 Hook Points

These are the exact locations where Phase 2 should connect:

### Rule engine
- `lib/features/sms_receiver/sms_receiver.dart:20` — `// TODO(phase-2): route through RuleEngine`
- After saving an incoming SMS to history, the rule engine should check the message against all enabled rules.

### Rule matching
- `lib/features/forwarding/domain/forwarder.dart` — Forwarder interface is ready for implementation
- `lib/features/forwarding/data/sms_forwarder.dart` — Stub (`UnimplementedError('Phase 3')`)
- `lib/features/forwarding/data/telegram_forwarder.dart` — Stub (`UnimplementedError('Phase 3')`)
- `lib/features/forwarding/data/email_forwarder.dart` — Stub (`UnimplementedError('Phase 3')`)

### Dashboard real data
- `lib/features/dashboard/data/dashboard_repository.dart:30` — `// TODO(phase-2): detect SIM info via platform channel`

### Forward queue retry logic
- `lib/core/database/daos.dart` — `ForwardQueueDao` is fully wired; retry logic goes in Phase 4

### Foreground service notification
- `android/app/src/main/kotlin/com/smsforward/sms_forward_pro/SmsForwardService.kt:70` — `// TODO(phase-2): read actual counts from database`
