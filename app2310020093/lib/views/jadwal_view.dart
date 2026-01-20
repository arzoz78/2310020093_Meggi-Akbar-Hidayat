import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/jadwal_controller.dart';
import '../models/jadwal_matakuliah.dart';

class JadwalView extends StatelessWidget {
  final JadwalController controller = Get.put(JadwalController());

  JadwalView({super.key});

  void _showForm(BuildContext context, {JadwalMatakuliah? jadwal}) {
    final isEdit = jadwal != null;
    final kdMtkController = TextEditingController(text: isEdit ? jadwal!.kdMtk : '');
    final nidnController = TextEditingController(text: isEdit ? jadwal.nidn : '');
    final semesterController = TextEditingController(text: isEdit ? jadwal.semester : '');
    final prodiController = TextEditingController(text: isEdit ? jadwal.prodi : '');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isEdit ? 'Edit Jadwal' : 'Tambah Jadwal'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: kdMtkController, decoration: const InputDecoration(labelText: 'Kode MTK')),
                TextField(controller: nidnController, decoration: const InputDecoration(labelText: 'NIDN')),
                TextField(controller: semesterController, decoration: const InputDecoration(labelText: 'Semester')),
                TextField(controller: prodiController, decoration: const InputDecoration(labelText: 'Prodi')),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                final newJadwal = JadwalMatakuliah(
                  id: isEdit ? jadwal.id : null,
                  kdMtk: kdMtkController.text,
                  nidn: nidnController.text,
                  semester: semesterController.text,
                  prodi: prodiController.text,
                );
                if (isEdit) {
                  controller.updateJadwal(jadwal.id!, newJadwal);
                } else {
                  controller.addJadwal(newJadwal);
                }
                Navigator.pop(context);
              },
              child: Text(isEdit ? 'Update' : 'Simpan'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jadwal Matakuliah'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showForm(context),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.jadwalList.isEmpty) {
          return const Center(child: Text('Tidak ada data jadwal'));
        }
        return ListView.builder(
          itemCount: controller.jadwalList.length,
          itemBuilder: (context, index) {
            final jadwal = controller.jadwalList[index];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                title: Text('Kode MTK: ${jadwal.kdMtk}'),
                subtitle: Text('NIDN: ${jadwal.nidn} | Prodi: ${jadwal.prodi}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => _showForm(context, jadwal: jadwal),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => controller.deleteJadwal(jadwal.id!),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}