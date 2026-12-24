import 'package:flutter_test/flutter_test.dart';
import 'package:pisa/core/utils/format_utils.dart';
import 'package:pisa/core/utils/validators.dart';

void main() {
  group('FormatUtils', () {
    test('converts single and multi-digit numbers including 10 to Khmer', () {
      expect(FormatUtils.toKhmerDigits(0), '០');
      expect(FormatUtils.toKhmerDigits(7), '៧');
      expect(FormatUtils.toKhmerDigits(10), '១០');
      expect(FormatUtils.toKhmerDigits(25), '២៥');
    });

    test('formats large counts compactly', () {
      expect(FormatUtils.formatCount(950), '950');
      expect(FormatUtils.formatCount(1500), '1.5K');
      expect(FormatUtils.formatCount(2000000), '2M');
    });
  });

  group('Validators', () {
    test('validates email addresses', () {
      expect(Validators.email(''), isNotNull);
      expect(Validators.email('invalid-email'), isNotNull);
      expect(Validators.email('chef@pisa.app'), isNull);
    });

    test('validates names properly', () {
      expect(Validators.name('', fieldName: 'First name'), isNotNull);
      expect(Validators.name('1234', fieldName: 'First name'), isNotNull);
      expect(Validators.name('A', fieldName: 'First name'), isNotNull);
      expect(Validators.name('Sokha', fieldName: 'First name'), isNull);
    });

    test('validates passwords and confirmation', () {
      expect(Validators.password('123'), isNotNull);
      expect(Validators.password('secret123'), isNull);
      expect(Validators.confirmPassword('other', 'secret123'), isNotNull);
      expect(Validators.confirmPassword('secret123', 'secret123'), isNull);
    });
  });
}
