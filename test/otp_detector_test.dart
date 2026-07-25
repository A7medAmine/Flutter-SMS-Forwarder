import 'package:flutter_test/flutter_test.dart';
import 'package:sms_forward_pro/features/rules/domain/otp_detector.dart';

void main() {
  group('OtpDetector', () {
    late OtpDetector detector;

    setUp(() {
      detector = const OtpDetector();
    });

    test('detects OTP with keyword and digit pattern', () {
      expect(detector.isOtp('Your verification code is 123456'), isTrue);
      expect(detector.isOtp('OTP: 789012'), isTrue);
      expect(detector.isOtp('Use code 482910 to login'), isTrue);
    });

    test('detects OTP with one-time password keyword', () {
      expect(detector.isOtp('Your one-time password is 654321'), isTrue);
    });

    test('rejects message with keyword but no digits', () {
      expect(detector.isOtp('Your verification code is'), isFalse);
    });

    test('rejects message with digits but no keyword', () {
      expect(detector.isOtp('Call me at 123456'), isFalse);
    });

    test('rejects message with neither keyword nor digits', () {
      expect(detector.isOtp('Hello, how are you?'), isFalse);
    });

    test('detects OTP with custom digit lengths', () {
      final custom = OtpDetector(digitLengths: [8]);
      expect(custom.isOtp('Your code is 12345678'), isTrue);
      expect(custom.isOtp('Your code is 123456'), isFalse);
    });

    test('requireBoth=false matches on keyword alone', () {
      final loose = OtpDetector(requireBoth: false);
      expect(loose.isOtp('Your verification code has arrived'), isTrue);
    });

    test('requireBoth=false matches on digits alone', () {
      final loose = OtpDetector(requireBoth: false);
      expect(loose.isOtp('Here is 123456'), isTrue);
    });

    test('matches multiple digit lengths', () {
      final multi = OtpDetector(digitLengths: [4, 6, 8]);
      expect(multi.isOtp('Code: 1234'), isTrue);
      expect(multi.isOtp('Code: 123456'), isTrue);
      expect(multi.isOtp('Code: 12345678'), isTrue);
    });

    test('does not match digits embedded in longer numbers', () {
      expect(detector.isOtp('Reference 1234567'), isFalse);
    });

    test('case insensitive keyword matching', () {
      expect(detector.isOtp('YOUR VERIFICATION CODE IS 123456'), isTrue);
      expect(detector.isOtp('Otp: 123456'), isTrue);
    });

    test('detects common OTP keywords', () {
      const messages = [
        'one-time password: 123456',
        '2FA code: 123456',
        'security code: 123456',
        'mfa code: 123456',
        'totp: 123456',
      ];
      for (final msg in messages) {
        expect(detector.isOtp(msg), isTrue, reason: 'Should detect: $msg');
      }
    });
  });
}
