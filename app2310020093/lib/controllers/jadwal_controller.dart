import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/jadwal_matakuliah.dart';

class JadwalController extends GetxController {
  var jadwalList = <JadwalMatakuliah>[].obs;
  final String apiUrl = 'http://127.0.0.1:8000/api/jadwalmatakuliah';

  @override
  void onInit() {
    super.onInit();
    fetchJadwal();
  }

  Future<void> fetchJadwal() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        jadwalList.value = data.map((item) => JadwalMatakuliah.fromJson(item)).toList();
      } else {
        Get.snackbar('Error', 'Gagal mengambil data jadwal');
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan: $e');
    }
  }

  Future<void> addJadwal(JadwalMatakuliah jadwal) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(jadwal.toJson()),
      );
      if (response.statusCode == 201) {
        jadwalList.add(JadwalMatakuliah.fromJson(json.decode(response.body)));
        Get.snackbar('Sukses', 'Jadwal berhasil ditambahkan');
      } else {
        Get.snackbar('Error', 'Gagal menambahkan jadwal');
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan: $e');
    }
  }

  Future<void> updateJadwal(int id, JadwalMatakuliah jadwal) async {
    try {
      final response = await http.put(
        Uri.parse('$apiUrl/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(jadwal.toJson()),
      );
      if (response.statusCode == 200) {
        final index = jadwalList.indexWhere((j) => j.id == id);
        if (index != -1) {
          jadwalList[index] = JadwalMatakuliah.fromJson(json.decode(response.body));
        }
        Get.snackbar('Sukses', 'Jadwal berhasil diupdate');
      } else {
        Get.snackbar('Error', 'Gagal mengupdate jadwal');
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan: $e');
    }
  }

  Future<void> deleteJadwal(int id) async {
    try {
      final response = await http.delete(Uri.parse('$apiUrl/$id'));
      if (response.statusCode == 204) {
        jadwalList.removeWhere((j) => j.id == id);
        Get.snackbar('Sukses', 'Jadwal berhasil dihapus');
      } else {
        Get.snackbar('Error', 'Gagal menghapus jadwal');
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan: $e');
    }
  }
}