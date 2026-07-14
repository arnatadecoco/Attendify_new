import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';

import 'package:attendance_tracker/app/data/local/my_shared_pref.dart';
import 'package:attendance_tracker/app/data/models/lecturer.dart';
import 'package:attendance_tracker/app/data/repositories/lecturers_repository.dart';
import 'package:attendance_tracker/app/routes/app_pages.dart';

class AuthController extends GetxController {
  final LecturersRepository _repository = LecturersRepository();

  final isLoading = false.obs;

  final usernameC = TextEditingController();
  final passwordC = TextEditingController();
  final nameC = TextEditingController();
  final nipC = TextEditingController();
  final emailC = TextEditingController();

  @override
  void onClose() {
    usernameC.dispose();
    passwordC.dispose();
    nameC.dispose();
    nipC.dispose();
    emailC.dispose();
    super.onClose();
  }

  // ================= REGISTER =================

Future<void> register() async {
  if (nameC.text.isEmpty ||
      nipC.text.isEmpty ||
      emailC.text.isEmpty ||
      usernameC.text.isEmpty ||
      passwordC.text.isEmpty) {
    Get.snackbar(
      'Gagal',
      'Semua data wajib diisi',
      snackPosition: SnackPosition.BOTTOM,
    );
    return;
  }

  isLoading.value = true;

  try {
    final lecturer = Lecturer(
      id: const Uuid().v4(),
      username: usernameC.text.trim(),
      password: passwordC.text.trim(),
      name: nameC.text.trim(),
      nip: nipC.text.trim(),
      email: emailC.text.trim(),
    );

    final result =
        await _repository.insertLecturer(lecturer);

    if (result > 0) {
      Get.snackbar(
        'Berhasil 🎉',
        'Akun dosen berhasil dibuat',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );

      // Kosongkan form
      nameC.clear();
      nipC.clear();
      emailC.clear();
      usernameC.clear();
      passwordC.clear();

      // Pindah ke login setelah 1 detik
      Future.delayed(
        const Duration(seconds: 1),
        () {
          Get.offNamed(Routes.login);
        },
      );
    }
  } catch (e) {
  String message = 'Terjadi kesalahan';

  if (e.toString().contains('Lecturers.email')) {
    message = 'Email sudah terdaftar';
  } else if (e.toString().contains('Lecturers.username')) {
    message = 'Username sudah digunakan';
  } else if (e.toString().contains('Lecturers.nip')) {
    message = 'NIP/NIDN sudah terdaftar';
  }

  Get.snackbar(
    'Registrasi Gagal',
    message,
    snackPosition: SnackPosition.BOTTOM,
  );
}
}

  // ================= LOGIN =================

  Future<void> login() async {
    isLoading.value = true;

    try {
      final lecturer = await _repository.login(
        usernameC.text.trim(),
        passwordC.text.trim(),
      );

      if (lecturer == null) {
        Get.snackbar(
          'Login Gagal',
          'Username atau password salah',
        );
        return;
      }

      // Simpan session login
      await MySharedPref.setIsLoggedIn(true);
      if (MySharedPref.getIsFirstOpen()) {
        Get.offAllNamed(Routes.landing);
      } else {
        Get.offAllNamed(Routes.home);
      }

      await MySharedPref.setLecturerName(
        lecturer.name,
      );
      await MySharedPref.setLecturerNip(
        lecturer.nip,
      );

      Get.snackbar(
        'Berhasil',
        'Selamat datang ${lecturer.name}',
      );

      Get.offAllNamed(
        Routes.landing,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }
}