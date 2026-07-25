import 'package:flutter_test/flutter_test.dart';
import 'package:sms_forward_pro/core/database/app_database.dart';
import 'package:sms_forward_pro/features/rules/domain/template_renderer.dart';

void main() {
  group('TemplateRenderer', () {
    late TemplateRenderer renderer;

    setUp(() {
      renderer = TemplateRenderer();
    });

    test('renders all placeholders', () {
      final result = renderer.render(
        template: '{contact}|{number}|{message}|{date}|{time}|{sim}|{rule}',
        contactName: 'John Doe',
        number: '+1234567890',
        message: 'Hello World',
        sim: 'SIM1',
        ruleId: 1,
        ruleName: 'Test Rule',
        dateTime: DateTime(2025, 1, 15, 14, 30, 0),
      );
      expect(result, equals('John Doe|+1234567890|Hello World|2025-01-15|14:30:00|SIM1|Test Rule'));
    });

    test('handles empty contact name', () {
      final result = renderer.render(
        template: 'From: {contact}',
        contactName: '',
        number: '+1234567890',
        message: 'Hi',
        sim: 'SIM1',
        ruleId: 1,
        ruleName: 'Rule',
        dateTime: DateTime(2025, 6, 1),
      );
      expect(result, contains('From:'));
    });

    test('unknown placeholders are left as-is', () {
      final result = renderer.render(
        template: '{contact} {unknown} {message}',
        contactName: 'Alice',
        number: '+1',
        message: 'Hey',
        sim: 'SIM1',
        ruleId: 1,
        ruleName: 'Rule',
        dateTime: DateTime(2025, 6, 1),
      );
      expect(result, equals('Alice {unknown} Hey'));
    });

    test('repeated placeholders all replaced', () {
      final result = renderer.render(
        template: '{message} || {message}',
        contactName: '',
        number: '',
        message: 'test',
        sim: '',
        ruleId: 1,
        ruleName: '',
        dateTime: DateTime(2025, 6, 1),
      );
      expect(result, equals('test || test'));
    });

    test('renderFromTemplate delegates correctly', () {
      final template = MessageTemplate(
        id: 1,
        templateName: 'Test',
        templateBody: 'From {contact}: {message}',
        isDefault: 0,
      );
      final result = renderer.renderFromTemplate(
        template: template,
        contactName: 'Bob',
        number: '+9876',
        message: 'Hi there',
        sim: 'SIM2',
        ruleId: 1,
        ruleName: 'Rule',
        dateTime: DateTime(2025, 6, 1),
      );
      expect(result, equals('From Bob: Hi there'));
    });

    test('renderFromString delegates correctly', () {
      final result = renderer.renderFromString(
        template: '{number} says {message}',
        contactName: '',
        number: '+555',
        message: 'Hello',
        sim: '',
        ruleId: 1,
        ruleName: '',
        dateTime: DateTime(2025, 6, 1),
      );
      expect(result, equals('+555 says Hello'));
    });

    test('date formatting is zero-padded', () {
      final result = renderer.render(
        template: '{date} {time}',
        contactName: '',
        number: '',
        message: '',
        sim: '',
        ruleId: 1,
        ruleName: '',
        dateTime: DateTime(2025, 1, 5, 3, 7, 9),
      );
      expect(result, equals('2025-01-05 03:07:09'));
    });
  });
}
