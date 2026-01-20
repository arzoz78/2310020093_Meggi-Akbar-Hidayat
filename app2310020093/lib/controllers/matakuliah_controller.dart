import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/matakuliah.dart';

class MatakuliahController extends GetxController {
  var matakuliahList = <Matakuliah>[].obs;
  final String apiUrl = 'http://127.0.0.1:8000/api/matakuliah';

  @override
  void onInit() {
    super.onInit();
    fetchMatakuliah();
  }

  Future<void> fetchMatakuliah() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        matakuliahList.value = data.map((item) => Matakuliah.fromJson(item)).toList();
      } else {
        Get.snackbar('Error', 'Gagal mengambil data matakuliah');
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan: $e');
    }
  }

  Future<void> addMatakuliah(Matakuliah matakuliah) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(matakuliah.toJson()),
      );
      if (response.statusCode == 201) {
        matakuliahList.add(Matakuliah.fromJson(json.decode(response.body)));
        Get.snackbar('Sukses', 'Matakuliah berhasil ditambahkan');
      } else {
        Get.snackbar('Error', 'Gagal menambahkan matakuliah');
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan: $e');
    }
  }

  Future<void> updateMatakuliah(int id, Matakuliah matakuliah) async {
    try {
      final response = await http.put(
        Uri.parse('$apiUrl/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(matakuliah.toJson()),
      );
      if (response.statusCode == 200) {
        final index = matakuliahList.indexWhere((m) => m.id == id);
        if (index != -1) {
          matakuliahList[index] = Matakuliah.fromJson(json.decode(response.body));
        }
        Get.snackbar('Sukses', 'Matakuliah berhasil diupdate');
      } else {
        Get.snackbar('Error', 'Gagal mengupdate matakuliah');
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan: $e');
    }
  }

  Future<void> deleteMatakuliah(int id) async {
    try {
      final response = await http.delete(Uri.parse('$apiUrl/$id'));
      if (response.statusCode == 204) {
        matakuliahList.removeWhere((m) => m.id == id);
        Get.snackbar('Sukses', 'Matakuliah berhasil dihapus');
      } else {
        Get.snackbar('Error', 'Gagal menghapus matakuliah');
      }
    } catch (e) {
      Get.snackbar('Error', 'Terjadi kesalahan: $e');
    }
  }
}