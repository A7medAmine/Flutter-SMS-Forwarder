import 'dart:io';
import '../../../core/database/app_database.dart';

class TemplateRenderer {
  String render({
    required String template,
    required String contactName,
    required String number,
    required String message,
    required String sim,
    required int ruleId,
    required String ruleName,
    DateTime? dateTime,
  }) {
    final now = dateTime ?? DateTime.now();
    final dateStr =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    final timeStr =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';

    String result = template;
    result = result.replaceAll('{contact}', contactName);
    result = result.replaceAll('{number}', number);
    result = result.replaceAll('{message}', message);
    result = result.replaceAll('{date}', dateStr);
    result = result.replaceAll('{time}', timeStr);
    result = result.replaceAll('{sim}', sim);
    result = result.replaceAll('{rule}', ruleName);
    result = result.replaceAll('{device}', _deviceName);
    return result;
  }

  String get _deviceName {
    try {
      return Platform.operatingSystemVersion;
    } catch (_) {
      return 'Android Device';
    }
  }

  String renderFromTemplate({
    required MessageTemplate template,
    required String contactName,
    required String number,
    required String message,
    required String sim,
    required int ruleId,
    required String ruleName,
    DateTime? dateTime,
  }) {
    return render(
      template: template.templateBody,
      contactName: contactName,
      number: number,
      message: message,
      sim: sim,
      ruleId: ruleId,
      ruleName: ruleName,
      dateTime: dateTime,
    );
  }

  String renderFromString({
    required String template,
    required String contactName,
    required String number,
    required String message,
    required String sim,
    required int ruleId,
    required String ruleName,
    DateTime? dateTime,
  }) {
    return render(
      template: template,
      contactName: contactName,
      number: number,
      message: message,
      sim: sim,
      ruleId: ruleId,
      ruleName: ruleName,
      dateTime: dateTime,
    );
  }
}
