import 'otp_constants.dart';

class OtpDetector {
  final List<int> _digitLengths;
  final bool _requireBoth;

  const OtpDetector({
    List<int>? digitLengths,
    bool requireBoth = true,
  })  : _digitLengths = digitLengths ?? OtpConstants.defaultDigitLengths,
        _requireBoth = requireBoth;

  bool isOtp(String body) {
    final hasKeyword = _containsOtpKeyword(body);
    final hasDigitPattern = _matchesDigitPattern(body);

    if (_requireBoth) {
      return hasKeyword && hasDigitPattern;
    }
    return hasKeyword || hasDigitPattern;
  }

  bool _containsOtpKeyword(String body) {
    final lower = body.toLowerCase();
    return OtpConstants.keywordHints.any((kw) => lower.contains(kw));
  }

  bool _matchesDigitPattern(String body) {
    for (final length in _digitLengths) {
      final pattern = RegExp('(?<!\\d)\\d{$length}(?!\\d)');
      if (pattern.hasMatch(body)) return true;
    }
    return false;
  }
}
