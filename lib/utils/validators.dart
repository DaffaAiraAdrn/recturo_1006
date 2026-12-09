/// Aturan validasi isian formulir. Fungsi murni: mudah diuji (Langkah 6).
class Validators {
  Validators._();

  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static String? email(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Email wajib diisi.';
    if (!_emailPattern.hasMatch(email)) return 'Format email tidak valid.';
    return null;
  }

  static String? password(String? value) {
    final password = value ?? '';
    if (password.isEmpty) return 'Kata sandi wajib diisi.';
    // Sama dengan aturan Firebase (minimal 6 karakter).
    if (password.length < 6) return 'Kata sandi minimal 6 karakter.';
    return null;
  }
}
