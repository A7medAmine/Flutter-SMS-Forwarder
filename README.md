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
- ✅ Drift database schema (all 7 tables)
- ✅ SQLCipher encrypted database with auto-generated key
- ✅ SmsReceiver (Android BroadcastReceiver for SMS_RECEIVED)
- ✅ BootReceiver + SmsForwardService (foreground service with notification)
- ✅ Platform channel bridge (Dart <-> Kotlin)
- ✅ PermissionsRepository (SMS, Notifications, Battery Optimization)
- ✅ Dashboard, Rules, History, Settings, About screens
- ✅ GoRouter with 5-tab shell navigation
- ✅ M3 theme with Inter font matching Stitch design

## Phase 2 — Complete

- ✅ Rule engine (priority ordering, schedule/SIM/contact filtering, OTP detection, keywords, regex)
- ✅ Template renderer with 8 placeholder variables ({contact} {number} {message} {date} {time} {sim} {device} {rule})
- ✅ Rule modes: forwardAll, onlyContacts, ignoreContacts, otpOnly, keywords, regex
- ✅ Rule filtering by SIM slot, time range, and weekdays
- ✅ Rules list screen with cards, toggle, edit, copy, delete, FAB, empty state
- ✅ Rule editor screen (full form: name, mode, contacts, keywords, regex, OTP, SIM, schedule, destinations, priority, template selector)
- ✅ Contacts service (manual add, cached lookup, permission request)
- ✅ Templates screen (list + modal editor for create/edit/delete)
- ✅ SMS receiver wired to rule engine
- ✅ Schema v2 migration (contact_list, otp_digit_lengths, selected_template_id)

## Phase 3 — Complete

- ✅ **SMS Forwarder** (`lib/features/forwarding/data/sms_forwarder.dart`): Real multi-number SMS via Android SmsManager (platform channel). Sends to all configured destination numbers. Uses SEND_SMS permission. Handles multi-part SMS for long bodies.
- ✅ **Telegram Forwarder** (`lib/features/forwarding/data/telegram_forwarder.dart`): Real Bot API via HTTP. Supports Markdown/HTML parse_mode. Bot token + chat ID stored encrypted via SettingsDao.
- ✅ **Email Forwarder** (`lib/features/forwarding/data/email_forwarder.dart`): Real SMTP via `mailer` package. Supports Gmail defaults (smtp.gmail.com:587 STARTTLS / 465 SSL). App Password auth. Template-rendered subject line. Credentials stored encrypted via SettingsDao.
- ✅ **Telegram Settings Screen** (`lib/features/settings/presentation/telegram_settings_screen.dart`): Bot Token, Chat ID, Parse Mode fields. Test button sends real test message.
- ✅ **Email Settings Screen** (`lib/features/settings/presentation/email_settings_screen.dart`): SMTP Host, Port, Encryption, Username, Password, To Address, Subject template fields. Test button sends real test email.
- ✅ **SMS Settings Screen** (`lib/features/settings/presentation/sms_settings_screen.dart`): Add/remove destination numbers list.
- ✅ **Settings Hub** (`lib/features/settings/presentation/settings_screen.dart`): Cards linking to Telegram, Email, SMS, Templates, About.
- ✅ **Rule engine** updated: Removed Phase 2 UnimplementedError catch. Real ForwardResult handling with per-destination sent/failed status + error messages. Wired through DI providers.
- ✅ **History** updated: Schema v3 adds `destination_errors` column. Per-destination send status and error recording.
- ✅ **Schema v3** migration: `ALTER TABLE message_history ADD COLUMN destination_errors TEXT`
- ✅ Platform channel for SMS sending (`MainActivity.kt` — `com.smsforward.sms_sender`): `sendSms` method using `SmsManager.sendTextMessage` / `sendMultipartTextMessage`.

## Phase 4 — Complete

- ✅ **Offline Queue + Retry** (`lib/features/forwarding/domain/queue_service.dart`): Queues Telegram/Email when offline via `connectivity_plus`. Retry worker polls every 30s. Max retries (default 5). Uses ForwardQueue table (Drift). Crash-safe (survives restart).
- ✅ **Real Foreground Notification**: `ForegroundServiceManager.refreshStats()` queries Drift and sends real received/forwarded/pending counts to Kotlin via `updateNotification` MethodChannel.
- ✅ **Dashboard Real Stats** (`lib/features/dashboard/`): Real forwarded/pending/failed counts from Drift queries. Last SMS card, system status (internet/SIM/battery), permissions expandable.
- ✅ **History Screen** (`lib/features/history/`): Search (LIKE), filter by status/method/date, detail bottom sheet, single delete, bulk delete (older than X days / all), export CSV/JSON via `share_plus`.
- ✅ **Logs Screen** (`lib/features/logs/`): Filter by level (info/warning/error) and category (filter/forward/retry/sms/smtp/telegram), export CSV/JSON.
- ✅ **Full Settings Screen** (`lib/features/settings/`): Theme toggle (light/dark/system), language placeholder (en/ar/fr), notification/boot/auto-retry toggles, retry interval stepper, export settings JSON (secrets redacted), import settings (stub), backup/restore encrypted DB.
- ✅ **About Screen** (`lib/features/about/`): Version from `package_info_plus`, build history, technical details.
- ✅ **Dark Theme** (`lib/core/theme/app_theme.dart`): Full dark color scheme with dark card/nav/input styles.
- ✅ **Schema updates**: `SettingsDao.getAll()`, `HistoryDao.deleteById()`, `HistoryDao.insert()`.
- ✅ **Dependencies added**: `share_plus: ^12.0.2`, `package_info_plus: ^9.0.1`.
