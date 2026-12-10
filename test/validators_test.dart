import 'package:flutter_test/flutter_test.dart';
import 'package:recturo_1006/utils/validators.dart';

void main() {
  group('Validators.email', () {
    test('email kosong ditolak', () {
      expect(Validators.email(''), "Email wajib diisi.");
    });

    test('email tanpa domain lengkap ditolak', () {
      expect(Validators.email('nama@email'), 'Format email tidak valid.');
    });

    test('email dengan format benar diterima', () {
      expect(Validators.email('nama@email.com'), isNull);
      });
  });

  group('Validators.password', () {
    test('kata sandi kurang dari 6 karakter ditolak', () {
      expect(Validators.password('123'), 'Kata sandi minimal 6 karakter.');
    });
    test('kata sandi 6 karakter atau lebih diterima', () {
      expect(Validators.password('rahasia'), isNull);
    });
  });
} 